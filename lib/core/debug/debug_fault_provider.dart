import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'debug_fault_provider.freezed.dart';
part 'debug_fault_provider.g.dart';

@freezed
abstract class DebugFaultState with _$DebugFaultState {
  const factory DebugFaultState({
    @Default(false) bool failNextLoadOnce,
    @Default(false) bool failNextSaveOnce,
    @Default(false) bool forceEmptyOnce,
  }) = _DebugFaultState;
}

@Riverpod(keepAlive: true)
class DebugFaultController extends _$DebugFaultController {
  @override
  DebugFaultState build() => const DebugFaultState();

  void setFailNextLoadOnce(bool value) {
    state = state.copyWith(failNextLoadOnce: value);
  }

  void setFailNextSaveOnce(bool value) {
    state = state.copyWith(failNextSaveOnce: value);
  }

  void setForceEmptyOnce(bool value) {
    state = state.copyWith(forceEmptyOnce: value);
  }

  bool consumeLoadFailure() {
    if (!state.failNextLoadOnce) return false;
    state = state.copyWith(failNextLoadOnce: false);
    return true;
  }

  bool consumeSaveFailure() {
    if (!state.failNextSaveOnce) return false;
    state = state.copyWith(failNextSaveOnce: false);
    return true;
  }

  bool consumeForceEmpty() {
    if (!state.forceEmptyOnce) return false;
    state = state.copyWith(forceEmptyOnce: false);
    return true;
  }
}
