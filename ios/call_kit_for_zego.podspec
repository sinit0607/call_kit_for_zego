#
# CocoaPods fallback for apps that do not use Swift Package Manager.
# Same sources as ios/call_kit_for_zego/Package.swift; the ZEGO native SDK is
# downloaded at build time from ZEGO (download.sh, URL in ../DEPS.yaml).
#
require 'yaml'
require 'ostruct'
pubspec = OpenStruct.new YAML.load_file('../pubspec.yaml')

Pod::Spec.new do |s|
  s.name             = 'call_kit_for_zego'
  s.version          = pubspec.version
  s.summary          = 'Real-time audio/video calling for Flutter, powered by ZEGOCLOUD.'
  s.description      = pubspec.description
  s.homepage         = pubspec.homepage
  s.license          = { :file => '../LICENSE' }
  s.author           = { 'call_kit_for_zego' => 'https://github.com/sinit0607/call_kit_for_zego' }
  s.source           = { :path => '.' }
  s.source_files     = 'call_kit_for_zego/Sources/call_kit_for_zego/**/*.{h,m,mm}'
  s.public_header_files = 'call_kit_for_zego/Sources/call_kit_for_zego/include/**/*.h'
  s.static_framework = true
  s.dependency 'Flutter'
  s.vendored_frameworks = ['libs/*.xcframework']
  s.platform = :ios, '13.0'
  s.pod_target_xcconfig = {
    'DEFINES_MODULE' => 'YES',
    'EXCLUDED_ARCHS[sdk=iphonesimulator*]' => 'i386',
    'HEADER_SEARCH_PATHS' => '"${PODS_TARGET_SRCROOT}/call_kit_for_zego/Sources/call_kit_for_zego/include/call_kit_for_zego"'
  }

  s.prepare_command = 'sh download.sh'
  s.script_phases = [
    { :name => 'Download native dependency',
      :script => 'sh ${PODS_TARGET_SRCROOT}/download.sh',
      :execution_position => :before_compile,
      :input_files => [ '${PODS_TARGET_SRCROOT}/../DEPS.yaml' ],
      :output_files => [ '${PODS_TARGET_SRCROOT}/libs/*' ]
    }
  ]
end
