Pod::Spec.new do |spec|
  spec.name       = "HSADXSDK"
  spec.version    = "1.2.71"
  spec.summary    = "ad"
  spec.homepage   = "https://www.hungrystudio.com"
  spec.license    = { :type => 'Commercial', :file => 'HSADXSDK/LICENSE' }
  spec.author     = { "HSADXSDK Team" => "zhangsong@hungrystudio.com" }
  spec.platform   = :ios, '13.0'
  spec.swift_versions   = ['5.0']
  spec.static_framework = true

  spec.source = { :http => "https://github.com/zhangsongHungryStudio/HSADXSDK-release/releases/download/1.2.71/HSADXSDK-1.2.71.zip" }

  spec.vendored_frameworks = 'HSADXSDK/HSADXSDK.xcframework'
  spec.resources           = 'HSADXSDK/HSADX.bundle'
  # 包含内嵌源码（HSAnalyticsSDK 埋点模块、视频播放、IDFA/ATT 等）实际用到的系统依赖，缺一项都会导致外部集成方链接报错（undefined symbols）
  spec.frameworks          = 'Foundation', 'UIKit', 'WebKit', 'CoreTelephony', 'SystemConfiguration', 'Security', 'QuartzCore', 'CoreGraphics', 'AdSupport', 'AppTrackingTransparency', 'AVFoundation', 'AVKit', 'MediaPlayer', 'MobileCoreServices', 'StoreKit', 'ImageIO'
  spec.libraries            = 'sqlite3', 'z'

  spec.dependency 'lottie-ios'
  spec.dependency 'YYModel'
  spec.dependency 'SDWebImage'
  spec.dependency 'Protobuf'
  spec.dependency 'MMKV'
end
