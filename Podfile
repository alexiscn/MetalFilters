platform :ios, '15.0'
use_frameworks!

target 'MetalFilters' do
  pod 'MetalPetal', '1.25.2'
  pod 'MetalPetal/Swift', '1.25.2'
  pod 'MetalPetal/AppleSilicon', '1.25.2'
end

post_install do |installer|
  installer.pods_project.targets.each do |target|
    target.build_configurations.each do |config|
      config.build_settings['IPHONEOS_DEPLOYMENT_TARGET'] = '15.0'
    end
  end
end
