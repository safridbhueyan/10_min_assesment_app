// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'debug_fault_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(DebugFaultController)
final debugFaultControllerProvider = DebugFaultControllerProvider._();

final class DebugFaultControllerProvider
    extends $NotifierProvider<DebugFaultController, DebugFaultState> {
  DebugFaultControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'debugFaultControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$debugFaultControllerHash();

  @$internal
  @override
  DebugFaultController create() => DebugFaultController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DebugFaultState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DebugFaultState>(value),
    );
  }
}

String _$debugFaultControllerHash() =>
    r'3efbc72bddbedae6255fe03969425b6c8bbd024d';

abstract class _$DebugFaultController extends $Notifier<DebugFaultState> {
  DebugFaultState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<DebugFaultState, DebugFaultState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<DebugFaultState, DebugFaultState>,
              DebugFaultState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
