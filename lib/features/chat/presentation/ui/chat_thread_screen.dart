import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../app/moderation/models/report_target_type.dart';
import '../../../../app/moderation/presentation/cubit/blocked_user_cubit.dart';
import '../../../../app/moderation/presentation/ui/report_dialog.dart';
import '../../../../app/session/presentation/cubit/session_cubit.dart';
import '../../../../app/session/presentation/ui/account_registration_action.dart';
import '../../../../core/di/injection.dart';
import '../../../../l10n/l10n.dart';
import '../../../../shared/error_messages.dart';
import '../../models/chat_message_model.dart';
import '../../models/conversation_model.dart';
import '../cubit/chat_thread_cubit.dart';

class ChatThreadScreen extends StatelessWidget {
  const ChatThreadScreen({
    super.key,
    required this.conversation,
    this.peerId = '',
  });

  final ConversationModel conversation;

  /// Empty when the thread was opened from a notification, which does not
  /// carry the peer id. Blocking/reporting the peer is hidden in that case.
  final String peerId;

  @override
  Widget build(BuildContext context) {
    final hasPeer = peerId.isNotEmpty;

    return MultiBlocProvider(
      providers: [
        BlocProvider<SessionCubit>.value(value: getIt<SessionCubit>()),
        BlocProvider<ChatThreadCubit>(
          create: (_) => getIt<ChatThreadCubit>(param1: conversation.id),
        ),
        if (hasPeer)
          BlocProvider<BlockedUserCubit>(
            create: (_) => getIt<BlockedUserCubit>(param1: peerId),
          ),
      ],
      child: _ChatThreadView(conversation: conversation, peerId: peerId),
    );
  }
}

class _ChatThreadView extends StatelessWidget {
  const _ChatThreadView({required this.conversation, required this.peerId});

  final ConversationModel conversation;
  final String peerId;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final peerName = conversation.peerName.trim().isEmpty
        ? l10n.chatSellerFallbackName
        : conversation.peerName;
    final isGuest = context.watch<SessionCubit>().state.isAnonymousUser;

    return BlocListener<ChatThreadCubit, ChatThreadState>(
      listenWhen: (previous, current) => current.deleted && !previous.deleted,
      listener: (context, state) {
        final messenger = ScaffoldMessenger.of(context);
        Navigator.of(context).pop();
        messenger.showSnackBar(
          SnackBar(content: Text(l10n.chatDeleteConversationSuccess)),
        );
      },
      child: Scaffold(
        backgroundColor: const Color(0xFFF7F8FA),
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          foregroundColor: Colors.black87,
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                peerName,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              if (conversation.listingTitle.isNotEmpty)
                Text(
                  conversation.listingTitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 12, color: Colors.blue),
                ),
            ],
          ),
          actions: [_ThreadActions(conversation: conversation, peerId: peerId)],
        ),
        body: SafeArea(
          child: Column(
            children: [
              if (peerId.isNotEmpty) const _BlockedUserErrorBanner(),
              Expanded(
                child: BlocBuilder<ChatThreadCubit, ChatThreadState>(
                  builder: (context, state) {
                    if (state.isLoading && state.messages.isEmpty) {
                      return const Center(child: CircularProgressIndicator());
                    }

                    if (state.errorKey != null && state.messages.isEmpty) {
                      return _ThreadError(
                        errorKey: state.errorKey!,
                        onRetry: () => context.read<ChatThreadCubit>().retry(),
                      );
                    }

                    if (state.messages.isEmpty) {
                      return Center(
                        key: const ValueKey('chat-thread-empty'),
                        child: Padding(
                          padding: const EdgeInsets.all(24),
                          child: Text(
                            l10n.chatThreadEmpty,
                            textAlign: TextAlign.center,
                            style: const TextStyle(color: Colors.black54),
                          ),
                        ),
                      );
                    }

                    final messages = state.messages.reversed.toList(
                      growable: false,
                    );
                    return ListView.builder(
                      reverse: true,
                      padding: const EdgeInsets.all(16),
                      keyboardDismissBehavior:
                          ScrollViewKeyboardDismissBehavior.onDrag,
                      itemCount: messages.length,
                      itemBuilder: (context, index) => _MessageBubble(
                        key: ValueKey(
                          'chat-thread-message-${messages[index].id}',
                        ),
                        message: messages[index],
                        isMine: messages[index].senderId == state.userId,
                      ),
                    );
                  },
                ),
              ),
              BlocBuilder<ChatThreadCubit, ChatThreadState>(
                buildWhen: (previous, current) =>
                    previous.isSending != current.isSending ||
                    previous.sendErrorKey != current.sendErrorKey,
                builder: (context, state) => _MessageComposer(
                  isGuest: isGuest,
                  isSending: state.isSending,
                  sendErrorKey: state.sendErrorKey,
                  onSend: (text) =>
                      context.read<ChatThreadCubit>().sendMessage(text),
                  onPickPhoto: () => _pickPhoto(context),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _pickPhoto(BuildContext context) async {
    try {
      final file = await ImagePicker().pickImage(
        source: ImageSource.gallery,
        imageQuality: 80,
        maxWidth: 1600,
      );
      if (file == null) return;

      final bytes = await file.readAsBytes();
      if (!context.mounted) return;
      final extension = file.name.contains('.')
          ? file.name.split('.').last
          : 'jpg';
      await context.read<ChatThreadCubit>().sendPhoto(bytes, extension);
    } catch (error) {
      debugPrint('❌ [ChatThreadScreen] pickPhoto error: $error');
      if (!context.mounted) return;
      context.read<ChatThreadCubit>().reportAttachmentError();
    }
  }
}

class _ThreadActions extends StatelessWidget {
  const _ThreadActions({required this.conversation, required this.peerId});

  final ConversationModel conversation;
  final String peerId;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return BlocBuilder<BlockedUserCubit, BlockedUserState>(
      builder: (context, state) {
        return PopupMenuButton<String>(
          key: const ValueKey('chat-actions'),
          tooltip: l10n.chatThreadActionsTooltip,
          onSelected: (action) => _handle(context, action),
          itemBuilder: (context) => [
            if (peerId.isNotEmpty) ...[
              PopupMenuItem(
                value: 'report',
                key: ValueKey('chat-report-$peerId'),
                child: Text(l10n.chatReportPeerAction),
              ),
              PopupMenuItem(
                value: 'block',
                key: ValueKey('chat-block-$peerId'),
                child: Text(
                  state.isBlocked
                      ? l10n.chatUnblockPeerAction
                      : l10n.chatBlockPeerAction,
                ),
              ),
              const PopupMenuDivider(),
            ],
            PopupMenuItem(
              value: 'delete',
              key: ValueKey('chat-delete-${conversation.id}'),
              child: Text(l10n.chatDeleteConversationAction),
            ),
          ],
        );
      },
    );
  }

  Future<void> _handle(BuildContext context, String action) async {
    switch (action) {
      case 'report':
        await showReportDialog(
          context,
          targetType: ReportTargetType.user,
          targetId: peerId,
        );
      case 'block':
        await _toggleBlock(context);
      case 'delete':
        await _confirmDelete(context);
    }
  }

  Future<void> _toggleBlock(BuildContext context) async {
    final l10n = context.l10n;
    final cubit = context.read<BlockedUserCubit>();
    final wasBlocked = cubit.state.isBlocked;

    final confirmed = await _confirm(
      context,
      title: l10n.chatBlockConfirmTitle,
      body: l10n.chatBlockConfirmBody,
      confirmLabel: l10n.chatBlockConfirmButton,
    );
    if (!confirmed || !context.mounted) return;

    await cubit.toggleBlock();
    if (!context.mounted || cubit.state.errorKey != null) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          wasBlocked ? l10n.chatUnblockSuccess : l10n.chatBlockSuccess,
        ),
      ),
    );
  }

  Future<void> _confirmDelete(BuildContext context) async {
    final l10n = context.l10n;
    final confirmed = await _confirm(
      context,
      title: l10n.chatDeleteConversationConfirmTitle,
      body: l10n.chatDeleteConversationConfirmBody,
      confirmLabel: l10n.chatDeleteConversationConfirmButton,
    );
    if (!confirmed || !context.mounted) return;
    await context.read<ChatThreadCubit>().deleteConversation();
  }

  Future<bool> _confirm(
    BuildContext context, {
    required String title,
    required String body,
    required String confirmLabel,
  }) async {
    final l10n = context.l10n;
    final result = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(title),
        content: Text(body),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l10n.cancelButtonLabel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(confirmLabel),
          ),
        ],
      ),
    );
    return result ?? false;
  }
}

class _BlockedUserErrorBanner extends StatelessWidget {
  const _BlockedUserErrorBanner();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return BlocBuilder<BlockedUserCubit, BlockedUserState>(
      builder: (context, state) {
        final errorKey = state.errorKey;
        if (errorKey == null) return const SizedBox.shrink();

        return Container(
          width: double.infinity,
          color: Colors.red.shade50,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: SelectableText(
            messageForErrorKey(l10n, errorKey),
            style: TextStyle(fontSize: 12, color: Colors.red.shade700),
          ),
        );
      },
    );
  }
}

class _MessageBubble extends StatelessWidget {
  const _MessageBubble({
    super.key,
    required this.message,
    required this.isMine,
  });

  final ChatMessageModel message;
  final bool isMine;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: isMine ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        constraints: BoxConstraints(
          maxWidth: MediaQuery.sizeOf(context).width * 0.75,
        ),
        decoration: BoxDecoration(
          color: isMine ? Colors.blue : Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(16),
            topRight: const Radius.circular(16),
            bottomLeft: Radius.circular(isMine ? 16 : 4),
            bottomRight: Radius.circular(isMine ? 4 : 16),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            if (message.attachmentUrl.isNotEmpty) ...[
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  message.attachmentUrl,
                  width: 200,
                  fit: BoxFit.cover,
                  errorBuilder: (_, _, _) => Container(
                    width: 200,
                    height: 140,
                    color: isMine ? Colors.blue.shade300 : Colors.grey.shade200,
                    child: const Icon(Icons.broken_image_outlined),
                  ),
                ),
              ),
              if (message.body.trim().isNotEmpty) const SizedBox(height: 6),
            ],
            if (message.body.trim().isNotEmpty)
              Text(
                message.body,
                style: TextStyle(
                  fontSize: 14,
                  height: 1.35,
                  color: isMine ? Colors.white : Colors.black87,
                ),
              ),
            const SizedBox(height: 4),
            Text(
              _formatTime(message.createdAt),
              style: TextStyle(
                fontSize: 10,
                color: isMine ? Colors.white70 : Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _formatTime(DateTime value) {
    final hour = value.toLocal().hour.toString().padLeft(2, '0');
    final minute = value.toLocal().minute.toString().padLeft(2, '0');
    return '$hour:$minute';
  }
}

class _GuestComposer extends StatelessWidget {
  const _GuestComposer();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Container(
      key: const ValueKey('chat-guest-blocked'),
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l10n.guestActionRequiresAccount,
            style: const TextStyle(fontSize: 13, color: Colors.black87),
          ),
          const SizedBox(height: 8),
          Align(
            alignment: Alignment.centerRight,
            child: FilledButton(
              key: const ValueKey('chat-guest-register'),
              onPressed: () => openAccountRegistration(context),
              child: Text(l10n.createAccountButtonLabel),
            ),
          ),
        ],
      ),
    );
  }
}

class _MessageComposer extends StatefulWidget {
  const _MessageComposer({
    required this.isGuest,
    required this.isSending,
    required this.sendErrorKey,
    required this.onSend,
    required this.onPickPhoto,
  });

  final bool isGuest;
  final bool isSending;
  final String? sendErrorKey;
  final Future<bool> Function(String text) onSend;
  final VoidCallback onPickPhoto;

  @override
  State<_MessageComposer> createState() => _MessageComposerState();
}

class _MessageComposerState extends State<_MessageComposer> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    final text = _controller.text;
    if (text.trim().isEmpty || widget.isSending) return;
    final sent = await widget.onSend(text);
    if (sent && mounted) _controller.clear();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final errorKey = widget.sendErrorKey;

    if (widget.isGuest) return const _GuestComposer();

    return Container(
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (errorKey != null)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: SelectableText(
                key: const ValueKey('chat-thread-send-error'),
                messageForErrorKey(l10n, errorKey),
                style: TextStyle(
                  fontSize: 12,
                  color: Theme.of(context).colorScheme.error,
                ),
              ),
            ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              IconButton(
                key: const ValueKey('chat-attach'),
                tooltip: l10n.chatAttachPhotoTooltip,
                onPressed: widget.isSending ? null : widget.onPickPhoto,
                icon: const Icon(Icons.add_photo_alternate_outlined),
              ),
              Expanded(
                child: TextField(
                  key: const ValueKey('chat-input'),
                  controller: _controller,
                  enabled: !widget.isSending,
                  minLines: 1,
                  maxLines: 4,
                  textCapitalization: TextCapitalization.sentences,
                  decoration: InputDecoration(
                    hintText: l10n.chatMessageHint,
                    filled: true,
                    fillColor: const Color(0xFFF2F4F7),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 10,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(24),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              ValueListenableBuilder<TextEditingValue>(
                valueListenable: _controller,
                builder: (context, value, _) {
                  final canSend =
                      value.text.trim().isNotEmpty && !widget.isSending;
                  return IconButton.filled(
                    key: const ValueKey('chat-send'),
                    tooltip: l10n.chatSendTooltip,
                    onPressed: canSend ? _send : null,
                    icon: widget.isSending
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Icon(Icons.send),
                  );
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ThreadError extends StatelessWidget {
  const _ThreadError({required this.errorKey, required this.onRetry});

  final String errorKey;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Center(
      key: const ValueKey('chat-thread-error'),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SelectableText(
              messageForErrorKey(l10n, errorKey),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            FilledButton(
              key: const ValueKey('chat-thread-retry'),
              onPressed: onRetry,
              child: Text(l10n.retryButtonLabel),
            ),
          ],
        ),
      ),
    );
  }
}
