import Flutter
import UIKit

public class KirzRamInfoPlugin: NSObject, FlutterPlugin {
  public static func register(with registrar: FlutterPluginRegistrar) {
    let channel = FlutterMethodChannel(name: "kirz_ram_info", binaryMessenger: registrar.messenger())
    let instance = KirzRamInfoPlugin()
    registrar.addMethodCallDelegate(instance, channel: channel)
  }

  public func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
    switch call.method {
    case "getRamInfo":
      getRamInfo(result: result)
    default:
      result(FlutterMethodNotImplemented)
    }
  }
  
  private func getRamInfo(result: @escaping FlutterResult) {
    let totalRam = ProcessInfo.processInfo.physicalMemory
    let usedRam = getUsedMemory()
    
    let ramInfo: [String: Any] = [
      "totalRam": Int(totalRam),
      "usedRam": Int(usedRam)
    ]
    
    result(ramInfo)
  }
  
  private func getUsedMemory() -> UInt64 {
    var info = mach_task_basic_info()
    var count = mach_msg_type_number_t(MemoryLayout<mach_task_basic_info>.size)/4
    
    let kerr: kern_return_t = withUnsafeMutablePointer(to: &info) {
      $0.withMemoryRebound(to: integer_t.self, capacity: 1) {
        task_info(mach_task_self_,
                  task_flavor_t(MACH_TASK_BASIC_INFO),
                  $0,
                  &count)
      }
    }
    
    if kerr == KERN_SUCCESS {
      return info.resident_size
    } else {
      // Fallback: try to get system-wide memory usage
      return getSystemUsedMemory()
    }
  }
  
  private func getSystemUsedMemory() -> UInt64 {
    var vmStats = vm_statistics64()
    var infoCount = mach_msg_type_number_t(MemoryLayout<vm_statistics64>.size / MemoryLayout<integer_t>.size)
    
    let result = withUnsafeMutablePointer(to: &vmStats) {
      $0.withMemoryRebound(to: integer_t.self, capacity: Int(infoCount)) {
        host_statistics64(mach_host_self(), HOST_VM_INFO64, $0, &infoCount)
      }
    }
    
    if result == KERN_SUCCESS {
      let pageSize = UInt64(vm_kernel_page_size)
      let activePages = UInt64(vmStats.active_count)
      let inactivePages = UInt64(vmStats.inactive_count)
      let wiredPages = UInt64(vmStats.wire_count)
      let compressedPages = UInt64(vmStats.compressor_page_count)
      
      let usedMemory = (activePages + inactivePages + wiredPages + compressedPages) * pageSize
      return usedMemory
    }
    
    return 0
  }
}
