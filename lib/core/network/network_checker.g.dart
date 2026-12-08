// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'network_checker.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(networkChecker)
final networkCheckerProvider = NetworkCheckerProvider._();

final class NetworkCheckerProvider
    extends $FunctionalProvider<NetworkChecker, NetworkChecker, NetworkChecker>
    with $Provider<NetworkChecker> {
  NetworkCheckerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'networkCheckerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$networkCheckerHash();

  @$internal
  @override
  $ProviderElement<NetworkChecker> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  NetworkChecker create(Ref ref) {
    return networkChecker(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NetworkChecker value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NetworkChecker>(value),
    );
  }
}

String _$networkCheckerHash() => r'2a05a8a0d2f6dea766ca7c10aa5d730d6cfd5d2c';
