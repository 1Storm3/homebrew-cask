cask "rooftop" do
  arch arm: "arm64", intel: "x64"
  livecheck_arch = on_arch_conditional intel: "-x64"

  on_arm do
    version "3902.0.0"
    sha256 "0637410afafc1ae4fc34b0011efe072b78d4c740094435845cc638564787da17"
  end
  on_intel do
    version "3627.0.0"
    sha256 "d215a1d8887bc4fea49a08186a9b02c4e368485023ca7343976c79f22461f823"
  end

  url "https://dl.rooftop.gg/rooftop-#{version}-mac-#{arch}.zip"
  name "Rooftop"
  desc "Voice chat and screen sharing"
  homepage "https://rooftop.gg/"

  livecheck do
    url "https://dl.rooftop.gg/latest-mac#{livecheck_arch}.yml"
    strategy :electron_builder
    throttle days: 1
  end

  auto_updates true
  depends_on macos: :monterey

  app "Rooftop.app"

  uninstall quit: "gg.rooftop.Rooftop"

  zap trash: [
    "~/Library/Application Support/rooftop-native",
    "~/Library/Caches/rooftop-native",
    "~/Library/Preferences/gg.rooftop.Rooftop.plist",
  ]
end
