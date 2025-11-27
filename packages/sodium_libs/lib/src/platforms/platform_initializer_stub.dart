import '../sodium_platform.dart';

void ensureSodiumPlatformInitializedImpl() {
  if (SodiumPlatform.isRegistered) {
    return;
  }
  throw UnsupportedError('sodium_libs is not supported on this platform.');
}
