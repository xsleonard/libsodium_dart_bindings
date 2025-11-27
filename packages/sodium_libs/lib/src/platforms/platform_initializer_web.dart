import '../sodium_platform.dart';
import 'sodium_web.dart';

void ensureSodiumPlatformInitializedImpl() {
  if (SodiumPlatform.isRegistered) {
    return;
  }

  SodiumWeb.registerWith();
}
