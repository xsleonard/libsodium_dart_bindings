import 'dart:io' show Platform;

import '../sodium_platform.dart';
import 'sodium_android.dart';
import 'sodium_ios.dart';
import 'sodium_linux.dart';
import 'sodium_macos.dart';
import 'sodium_windows.dart';

void ensureSodiumPlatformInitializedImpl() {
  if (SodiumPlatform.isRegistered) {
    return;
  }

  if (Platform.isAndroid) {
    SodiumAndroid.registerWith();
    return;
  }
  if (Platform.isIOS) {
    SodiumIos.registerWith();
    return;
  }
  if (Platform.isMacOS) {
    SodiumMacos.registerWith();
    return;
  }
  if (Platform.isLinux) {
    SodiumLinux.registerWith();
    return;
  }
  if (Platform.isWindows) {
    SodiumWindows.registerWith();
    return;
  }

  throw UnsupportedError('sodium_libs is not supported on this platform.');
}
