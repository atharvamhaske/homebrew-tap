cask "meadows" do
  version "0.1.2"
  sha256 "aa0a7839b57dba7e527d46616b44d6e1feff0b40f2e583ccac6652bced228266"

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
