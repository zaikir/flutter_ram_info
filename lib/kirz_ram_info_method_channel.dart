import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'kirz_ram_info_platform_interface.dart';

class MethodChannelKirzRamInfo extends KirzRamInfoPlatform {
  @visibleForTesting
  final methodChannel = const MethodChannel('kirz_ram_info');

  @override
  Future<Map<String, dynamic>> getRamInfo() async {
    final result = await methodChannel.invokeMethod<Map<Object?, Object?>>('getRamInfo');
    if (result == null) {
      throw PlatformException(
        code: 'NULL_RESULT',
        message: 'Platform returned null result',
      );
    }
    return Map<String, dynamic>.from(result);
  }
}
