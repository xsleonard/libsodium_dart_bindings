import 'platform_initializer_stub.dart'
    if (dart.library.js) 'platform_initializer_web.dart'
    if (dart.library.io) 'platform_initializer_io.dart';

/// Ensures a [SodiumPlatform] implementation is registered for the current
/// isolate.
void ensureSodiumPlatformInitialized() => ensureSodiumPlatformInitializedImpl();
