import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:myapp/features/connectivity/data/repositories/connectivity_repository.dart';
import 'package:myapp/features/connectivity/presentation/cubit/connectivity_cubit.dart';

class _FakeConnectivityRepository implements ConnectivityRepository {
  final _statusController = StreamController<bool>.broadcast();
  ConnectivityProbeResult nextProbe = ConnectivityProbeResult.inconclusive;
  int recheckCount = 0;
  bool? _connected;

  @override
  Stream<bool> get isConnectedStream => _statusController.stream;

  @override
  bool? get isConnected => _connected;

  @override
  Future<ConnectivityProbeResult> recheckNow() async {
    recheckCount++;
    if (nextProbe == ConnectivityProbeResult.connected) _connected = true;
    if (nextProbe == ConnectivityProbeResult.disconnected) _connected = false;
    return nextProbe;
  }

  void emit(bool connected) {
    _connected = connected;
    _statusController.add(connected);
  }

  @override
  Future<void> dispose() => _statusController.close();
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late _FakeConnectivityRepository repository;

  setUp(() {
    repository = _FakeConnectivityRepository();
  });

  tearDown(() => repository.dispose());

  group('ConnectivityCubit', () {
    blocTest<ConnectivityCubit, ConnectivityState>(
      'starts as unknown',
      build: () => ConnectivityCubit(repository),
      verify: (cubit) => expect(cubit.state, const ConnectivityState.unknown()),
    );

    blocTest<ConnectivityCubit, ConnectivityState>(
      'reports connected when the repository emits true',
      build: () => ConnectivityCubit(repository),
      act: (cubit) async {
        repository.emit(true);
        await pumpEventQueue();
      },
      expect: () => const [ConnectivityState.connected()],
    );

    blocTest<ConnectivityCubit, ConnectivityState>(
      'confirms a disconnect with a probe before reporting it',
      setUp: () => repository.nextProbe = ConnectivityProbeResult.disconnected,
      build: () => ConnectivityCubit(repository),
      act: (cubit) async {
        repository.emit(false);
        await pumpEventQueue();
      },
      expect: () => const [ConnectivityState.disconnected()],
      verify: (_) => expect(repository.recheckCount, 1),
    );

    blocTest<ConnectivityCubit, ConnectivityState>(
      'stays unknown when the disconnect probe is inconclusive',
      build: () => ConnectivityCubit(repository),
      act: (cubit) async {
        repository.emit(false);
        await pumpEventQueue();
      },
      expect: () => isEmpty,
      verify: (_) => expect(repository.recheckCount, 1),
    );

    blocTest<ConnectivityCubit, ConnectivityState>(
      'retry reports the probe result',
      setUp: () => repository.nextProbe = ConnectivityProbeResult.connected,
      build: () => ConnectivityCubit(repository),
      act: (cubit) => cubit.retry(),
      expect: () => const [ConnectivityState.connected()],
      verify: (_) => expect(repository.recheckCount, 1),
    );
  });
}
