cask "ulanzi-mate" do
  version "1.1"
  sha256 "effff6b6465d9c748237dfb84200e117c6b3616367f1e4eb42335619d88ddcb6"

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
