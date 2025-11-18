import 'package:flutter/foundation.dart';
import 'package:universal_platform/universal_platform.dart';

class PlatformUtils {
  static bool get isWeb => kIsWeb;

  static bool get isMobile =>
      UniversalPlatform.isAndroid || UniversalPlatform.isIOS;

  static bool get isDesktop =>
      UniversalPlatform.isWindows ||
      UniversalPlatform.isMacOS ||
      UniversalPlatform.isLinux;

  static bool get isAndroid => UniversalPlatform.isAndroid;
  static bool get isIOS => UniversalPlatform.isIOS;

  // Feature detection
  static bool get supportsLocalNotifications => !isWeb;
  static bool get supportsBiometrics => isMobile;
  static bool get supportsFileSystem => !isWeb;

  // Browser detection (web only)
  static bool get isChrome =>
      kIsWeb && UniversalPlatform.value.toString().contains('Chrome');
  static bool get isFirefox =>
      kIsWeb && UniversalPlatform.value.toString().contains('Firefox');
  static bool get isSafari =>
      kIsWeb && UniversalPlatform.value.toString().contains('Safari');
}
