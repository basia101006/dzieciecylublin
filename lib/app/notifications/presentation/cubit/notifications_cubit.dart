import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

import '../../../../features/chat/data/repositories/conversation_repository.dart';
import '../../../../features/chat/models/conversation_model.dart';
import '../../../../features/listings/data/repositories/listing_repository.dart';
import '../../../../features/listings/data/repositories/saved_search_repository.dart';
import '../../../../features/listings/models/listing_matcher.dart';
import '../../../../features/listings/models/listing_model.dart';
import '../../../../features/listings/models/saved_search_model.dart';
import '../../../../features/notifications/data/repositories/notification_preferences_repository.dart';
import '../../../../features/notifications/data/repositories/notification_repository.dart';
import '../../../../features/notifications/models/app_notification_model.dart';
import '../../../../features/notifications/models/notification_preferences_model.dart';
import '../../../../shared/error_messages.dart';
import '../../../session/data/repositories/session_repository.dart';
import '../../../session/models/session_status_model.dart';

part 'notifications_cubit.freezed.dart';

@freezed
abstract class NotificationsState with _$NotificationsState {
  const factory NotificationsState({
    @Default(true) bool isLoading,
    @Default(<AppNotification>[]) List<AppNotification> notifications,
    @Default(0) int unreadCount,
    String? errorKey,
  }) = _NotificationsState;
}

/// Global notification orchestrator. It owns no feature UI: it listens to the
/// session, watched searches, the listings feed and conversations, then writes
/// in-app notifications through the notification repository. E-mail delivery
/// is intentionally out of scope here and will be handled by the backend.
@LazySingleton()
class NotificationsCubit extends Cubit<NotificationsState> {
  NotificationsCubit(
    this._sessionRepository,
    this._notificationRepository,
    this._preferencesRepository,
    this._savedSearchRepository,
    this._listingRepository,
    this._conversationRepository,
  ) : super(const NotificationsState()) {
    _sessionSubscription = _sessionRepository.sessionStream.listen(
      _onSessionChanged,
      onError: (Object error, StackTrace stackTrace) {
        debugPrint('❌ [NotificationsCubit] session stream error: $error');
        emit(state.copyWith(isLoading: false, errorKey: mapErrorToKey(error)));
      },
    );
  }

  final SessionRepository _sessionRepository;
  final NotificationRepository _notificationRepository;
  final NotificationPreferencesRepository _preferencesRepository;
  final SavedSearchRepository _savedSearchRepository;
  final ListingRepository _listingRepository;
  final ConversationRepository _conversationRepository;

  StreamSubscription<SessionStatusModel>? _sessionSubscription;
  StreamSubscription<List<AppNotification>>? _notificationsSubscription;
  StreamSubscription<NotificationPreferences>? _preferencesSubscription;
  StreamSubscription<List<SavedSearch>>? _savedSearchesSubscription;
  StreamSubscription<List<ListingModel>>? _listingsSubscription;
  StreamSubscription<List<ListingModel>>? _ownListingsSubscription;
  StreamSubscription<List<ConversationModel>>? _conversationsSubscription;

  String? _userId;
  NotificationPreferences _preferences = const NotificationPreferences();
  List<SavedSearch> _savedSearches = const [];
  List<ListingModel> _listings = const [];
  Map<String, ListingModel> _ownListingsBaseline = const {};
  bool _preferencesLoaded = false;

  /// Deterministic ids already written (or already present in the store), so
  /// re-emitting feeds never creates duplicate notifications.
  final Set<String> _knownIds = {};

  void _onSessionChanged(SessionStatusModel status) {
    if (status.isLoading) {
      emit(state.copyWith(isLoading: true, errorKey: null));
      return;
    }

    final userId = status.sessionOrNull?.userId;
    if (userId == _userId && _notificationsSubscription != null) return;

    _userId = userId;
    _cancelSubscriptions();
    _knownIds.clear();
    _savedSearches = const [];
    _listings = const [];
    _ownListingsBaseline = const {};
    _preferences = const NotificationPreferences();
    _preferencesLoaded = false;

    if (userId == null) {
      emit(const NotificationsState(isLoading: false));
      return;
    }

    _subscribe(userId);
  }

  void _subscribe(String userId) {
    emit(
      state.copyWith(
        isLoading: true,
        errorKey: null,
        notifications: const [],
        unreadCount: 0,
      ),
    );

    _notificationsSubscription = _notificationRepository
        .watchNotifications(userId)
        .listen(
          (notifications) {
            _knownIds.addAll(notifications.map((item) => item.id));
            emit(
              state.copyWith(
                isLoading: false,
                notifications: notifications,
                unreadCount: notifications.where((item) => !item.isRead).length,
                errorKey: null,
              ),
            );
          },
          onError: (Object error, StackTrace stackTrace) {
            debugPrint(
              '❌ [NotificationsCubit] notifications stream error: $error',
            );
            emit(
              state.copyWith(isLoading: false, errorKey: mapErrorToKey(error)),
            );
          },
        );

    _preferencesSubscription = _preferencesRepository
        .watchPreferences(userId)
        .listen(
          (preferences) {
            _preferences = preferences;
            _preferencesLoaded = true;
            _evaluateListings();
          },
          onError: (Object error, StackTrace stackTrace) {
            debugPrint(
              '❌ [NotificationsCubit] preferences stream error: $error',
            );
          },
        );

    _savedSearchesSubscription = _savedSearchRepository
        .watchSavedSearches(userId)
        .listen(
          (searches) {
            _savedSearches = searches;
            _evaluateListings();
          },
          onError: (Object error, StackTrace stackTrace) {
            debugPrint(
              '❌ [NotificationsCubit] saved searches stream error: $error',
            );
          },
        );

    _listingsSubscription = _listingRepository.watchActiveListings().listen(
      (listings) {
        _listings = listings;
        _evaluateListings();
      },
      onError: (Object error, StackTrace stackTrace) {
        debugPrint('❌ [NotificationsCubit] listings stream error: $error');
      },
    );

    _ownListingsSubscription = _listingRepository
        .watchUserListings(userId)
        .listen(
          _evaluateOwnListings,
          onError: (Object error, StackTrace stackTrace) {
            debugPrint(
              '❌ [NotificationsCubit] own listings stream error: $error',
            );
          },
        );

    _conversationsSubscription = _conversationRepository
        .watchConversations(userId)
        .listen(
          _evaluateConversations,
          onError: (Object error, StackTrace stackTrace) {
            debugPrint(
              '❌ [NotificationsCubit] conversations stream error: $error',
            );
          },
        );
  }

  void _evaluateListings() {
    final userId = _userId;
    if (userId == null || !_preferencesLoaded || !_preferences.inAppListings) {
      return;
    }

    for (final search in _savedSearches) {
      for (final listing in _listings) {
        final createdAt = listing.createdAt;
        if (createdAt == null || !createdAt.isAfter(search.createdAt)) {
          continue;
        }
        if (!listingMatchesSearch(listing, search.query, search.filters)) {
          continue;
        }

        final id = 'listing-${search.id}-${listing.id}';
        if (!_knownIds.add(id)) continue;

        unawaited(
          _persist(
            userId,
            AppNotification(
              id: id,
              type: AppNotificationType.listingMatch,
              createdAt: DateTime.now(),
              listingTitle: listing.title,
              searchQuery: search.query,
              searchCategory: search.filters.categories.length == 1
                  ? search.filters.categories.first
                  : '',
              listingId: listing.id,
            ),
          ),
        );
      }
    }
  }

  void _evaluateConversations(List<ConversationModel> conversations) {
    final userId = _userId;
    if (userId == null || !_preferencesLoaded || !_preferences.inAppMessages) {
      return;
    }

    for (final conversation in conversations) {
      if (conversation.isArchived || conversation.unreadCount <= 0) continue;

      final id =
          'message-${conversation.id}-'
          '${conversation.lastMessageAt.millisecondsSinceEpoch}';
      if (!_knownIds.add(id)) continue;

      unawaited(
        _persist(
          userId,
          AppNotification(
            id: id,
            type: AppNotificationType.message,
            createdAt: conversation.lastMessageAt,
            peerName: conversation.peerName,
            listingTitle: conversation.listingTitle,
            conversationId: conversation.id,
          ),
        ),
      );
    }
  }

  /// Watches the user's own listings to notify about new watchers and new
  /// reservations. The first emission only establishes a baseline so existing
  /// counters never produce retroactive notifications.
  void _evaluateOwnListings(List<ListingModel> listings) {
    final userId = _userId;
    if (userId == null) return;

    final previous = _ownListingsBaseline;
    _ownListingsBaseline = {
      for (final listing in listings) listing.id: listing,
    };
    if (previous.isEmpty) return;

    // Preferences resolve asynchronously and may arrive after the first
    // listings emission. Keep the baseline fresh regardless so the first real
    // change is compared instead of being swallowed as a new baseline.
    if (!_preferencesLoaded) return;

    for (final listing in listings) {
      final before = previous[listing.id];
      if (before == null) continue;

      if (_preferences.inAppWatched &&
          listing.watchedCount > before.watchedCount) {
        final id = 'watched-${listing.id}-${listing.watchedCount}';
        if (_knownIds.add(id)) {
          unawaited(
            _persist(
              userId,
              AppNotification(
                id: id,
                type: AppNotificationType.listingWatched,
                createdAt: DateTime.now(),
                listingTitle: listing.title,
                listingId: listing.id,
              ),
            ),
          );
        }
      }

      final becameReserved =
          listing.status == ListingStatus.reserved &&
          before.status != ListingStatus.reserved;
      if (_preferences.inAppReservations && becameReserved) {
        final reservedForName = listing.reservedForName ?? '';
        final id =
            'reservation-${listing.id}-'
            '${reservedForName.isEmpty ? 'unknown' : reservedForName}';
        if (_knownIds.add(id)) {
          unawaited(
            _persist(
              userId,
              AppNotification(
                id: id,
                type: AppNotificationType.reservation,
                createdAt: DateTime.now(),
                peerName: reservedForName,
                listingTitle: listing.title,
                listingId: listing.id,
              ),
            ),
          );
        }
      }
    }
  }

  Future<void> _persist(String userId, AppNotification notification) async {
    try {
      await _notificationRepository.addNotification(userId, notification);
    } catch (error) {
      debugPrint('❌ [NotificationsCubit] addNotification error: $error');
      // Allow the next feed emission to retry this notification.
      _knownIds.remove(notification.id);
    }
  }

  Future<void> markRead(String id) async {
    final userId = _userId;
    if (userId == null) return;
    try {
      await _notificationRepository.markRead(userId, id);
    } catch (error, stackTrace) {
      debugPrint('❌ [NotificationsCubit] markRead error: $error');
      debugPrintStack(stackTrace: stackTrace);
      if (!isClosed) emit(state.copyWith(errorKey: mapErrorToKey(error)));
    }
  }

  Future<void> markAllRead() async {
    final userId = _userId;
    if (userId == null) return;
    try {
      await _notificationRepository.markAllRead(userId);
    } catch (error, stackTrace) {
      debugPrint('❌ [NotificationsCubit] markAllRead error: $error');
      debugPrintStack(stackTrace: stackTrace);
      if (!isClosed) emit(state.copyWith(errorKey: mapErrorToKey(error)));
    }
  }

  /// Safe to call repeatedly: cancels the previous subscriptions first.
  void retry() {
    final userId = _userId;
    if (userId == null) return;

    _cancelSubscriptions();
    _subscribe(userId);
  }

  void _cancelSubscriptions() {
    _notificationsSubscription?.cancel();
    _notificationsSubscription = null;
    _preferencesSubscription?.cancel();
    _preferencesSubscription = null;
    _savedSearchesSubscription?.cancel();
    _savedSearchesSubscription = null;
    _listingsSubscription?.cancel();
    _listingsSubscription = null;
    _ownListingsSubscription?.cancel();
    _ownListingsSubscription = null;
    _conversationsSubscription?.cancel();
    _conversationsSubscription = null;
  }

  @override
  Future<void> close() {
    _sessionSubscription?.cancel();
    _cancelSubscriptions();
    return super.close();
  }
}
