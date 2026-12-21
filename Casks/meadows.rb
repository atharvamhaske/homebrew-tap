cask "meadows" do
  version "0.1.3"
  sha256 "31c4c5c8d72a7f9b428b13135b288abfd65768800bf17fda5216597bcbceee9a"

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
