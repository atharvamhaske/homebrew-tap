cask "meadows" do
  version "0.1.1"
  sha256 "03ff399836d62f10d1261beaf75fdc2b8a97e55170913376c851333b58f38dcf"

  url "https://github.com/atharvamhaske/meadows-releases/releases/download/v#{version}/Meadows.dmg",
      verified: "github.com/atharvamhaske/meadows-releases/"
  name "Meadows"
  desc "Pet and theme icons for Finder folders"
  homepage "https://trymeadows.site/"

  livecheck do
    url "https://trymeadows.site/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: ">= :sonoma"

  app "Meadows.app"

  # No zap: Meadows keeps the record of every folder it changed, and deleting it would strand changed folders.
  # Use Restore All in the app before uninstalling.
end
