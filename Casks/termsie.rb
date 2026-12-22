cask "termsie" do
  version "0.9.2"
  sha256 "dce2f739e6968857881368ebab55b0660803ffb1af9bcbafc700bebdd4e75a2e"

  url "https://github.com/tommihip/termsie/releases/download/v#{version}/Termsie-#{version}.dmg"
  name "Termsie"
  desc "Native macOS terminal with floating, colour-coded panes in one window"
  homepage "https://termsie.com"

  depends_on macos: ">= :sonoma"
  # Termsie replaces itself from inside the app; brew should not fight it over the version.
  auto_updates true

  app "Termsie.app"

  zap trash: [
    "~/.config/termsie",
    "~/Library/Preferences/com.termsie.app.plist",
    "~/Library/Saved Application State/com.termsie.app.savedState",
  ]
end
