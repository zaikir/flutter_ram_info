Pod::Spec.new do |s|
  s.name             = 'kirz_ram_info'
  s.version          = '0.0.1'
  s.summary          = 'A Flutter plugin to get RAM information on iOS.'
  s.description      = <<-DESC
A Flutter plugin to get total and used RAM information. iOS only.
                       DESC
  s.homepage         = 'https://github.com/yourorg/kirz_ram_info'
  s.license          = { :file => '../LICENSE' }
  s.author           = { 'Your Company' => 'email@example.com' }
  s.source           = { :path => '.' }
  s.source_files = 'Classes/**/*'
  s.dependency 'Flutter'
  s.platform = :ios, '12.0'

  s.pod_target_xcconfig = { 'DEFINES_MODULE' => 'YES', 'EXCLUDED_ARCHS[sdk=iphonesimulator*]' => 'i386' }
  s.swift_version = '5.0'
end
