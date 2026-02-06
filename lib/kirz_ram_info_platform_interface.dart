import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'kirz_ram_info_method_channel.dart';

abstract class KirzRamInfoPlatform extends PlatformInterface {
  KirzRamInfoPlatform() : super(token: _token);

  static final Object _token = Object();

  static KirzRamInfoPlatform _instance = MethodChannelKirzRamInfo();

  static KirzRamInfoPlatform get instance => _instance;

  static set instance(KirzRamInfoPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  Future<Map<String, dynamic>> getRamInfo() {
    throw UnimplementedError('getRamInfo() has not been implemented.');
  }
}
