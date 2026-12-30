cask "menubar-timer" do
  version "0.2.0"
  sha256 "ac43a8f10b59f191015132079eba3a50266d2de5c23b7c8cd4dbcb217578192f"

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
