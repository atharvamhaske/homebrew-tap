cask "meadows" do
  version "0.1.6"
  sha256 "02247f5033b5f22ccf902c2dc5d161667fe60a095e4a3eecfcc0860ea3d8bf81"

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
