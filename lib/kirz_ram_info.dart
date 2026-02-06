library kirz_ram_info;

import 'kirz_ram_info_platform_interface.dart';

/// Information about device RAM
class RamInfo {
  /// Total RAM in bytes
  final int totalRam;

  /// Used RAM in bytes
  final int usedRam;

  /// Free RAM in bytes
  int get freeRam => totalRam - usedRam;

  /// Total RAM in MB
  double get totalRamMB => totalRam / (1024 * 1024);

  /// Used RAM in MB
  double get usedRamMB => usedRam / (1024 * 1024);

  /// Free RAM in MB
  double get freeRamMB => freeRam / (1024 * 1024);

  /// Total RAM in GB
  double get totalRamGB => totalRam / (1024 * 1024 * 1024);

  /// Used RAM in GB
  double get usedRamGB => usedRam / (1024 * 1024 * 1024);

  /// Free RAM in GB
  double get freeRamGB => freeRam / (1024 * 1024 * 1024);

  /// RAM usage percentage (0-100)
  double get usagePercentage => (usedRam / totalRam) * 100;

  RamInfo({
    required this.totalRam,
    required this.usedRam,
  });

  @override
  String toString() {
    return 'RamInfo(total: ${totalRamGB.toStringAsFixed(2)} GB, '
        'used: ${usedRamGB.toStringAsFixed(2)} GB, '
        'free: ${freeRamGB.toStringAsFixed(2)} GB, '
        'usage: ${usagePercentage.toStringAsFixed(1)}%)';
  }
}

/// Main class for accessing RAM information
class KirzRamInfo {
  /// Get current RAM information
  ///
  /// Throws [UnsupportedError] on Android
  /// Returns [RamInfo] on iOS
  static Future<RamInfo> getRamInfo() async {
    final data = await KirzRamInfoPlatform.instance.getRamInfo();
    return RamInfo(
      totalRam: data['totalRam'] as int,
      usedRam: data['usedRam'] as int,
    );
  }

  /// Get total RAM in bytes
  static Future<int> getTotalRam() async {
    final info = await getRamInfo();
    return info.totalRam;
  }

  /// Get used RAM in bytes
  static Future<int> getUsedRam() async {
    final info = await getRamInfo();
    return info.usedRam;
  }
}
