cask "menubar-timer" do
  version "0.1.0"
  sha256 "cecbb5da1a87ae2d1e3224511ec86e2c66e05a0e30c34f7e83c9ee0c11efe092"

  url "https://github.com/JahnTech/menubar-timer/releases/download/v#{version}/Menubar-Timer-#{version}.dmg"
  name "Menubar Timer"
  desc "Countdown timer for the menu bar"
  homepage "https://github.com/JahnTech/menubar-timer"

  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "Menubar Timer.app"

  uninstall quit: "com.jahntech.MenubarTimer"

  zap trash: "~/Library/Preferences/com.jahntech.MenubarTimer.plist"
end
