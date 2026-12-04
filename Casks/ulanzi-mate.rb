cask "ulanzi-mate" do
  version "1.0"
  sha256 "68332a8f4b62e8e804f88dcb98f388e7047c7b2ee9bc0d6478dffefc7217fba1"

  url "https://github.com/bemble/ulanzi-mate/releases/download/v#{version}/Ulanzi-Mate-#{version}.zip"
  name "Ulanzi Mate"
  desc "Menu-bar companion for Ulanzi VibeKey and D100H controllers"
  homepage "https://github.com/bemble/ulanzi-mate"

  depends_on macos: ">= :sequoia"

  app "Ulanzi Mate.app"

  uninstall quit: "app.ulanzimate"

  zap trash: [
    "~/Library/Application Support/Ulanzi Mate",
    "~/Library/Preferences/app.ulanzimate.plist",
  ]

  caveats <<~EOS
    Ulanzi Mate is not notarized by Apple, so macOS blocks it until you unblock it
    (again after each upgrade):

      xattr -dr com.apple.quarantine "/Applications/Ulanzi Mate.app"

    Or open it once, then click Open Anyway in
    System Settings > Privacy & Security.
  EOS
end
