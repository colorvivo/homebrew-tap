cask "iskitch" do
  version "2.1.0,40"
  sha256 "d702c4e8000126f8303fc2e691b932ea28979b10a5e2f6269990cf178af7915d"

  url "https://download.iskitch.com/direct/iSkitch-#{version.csv.first}-#{version.csv.second}.dmg"
  name "iSkitch"
  desc "Screenshot and annotation tool in the spirit of Skitch"
  homepage "https://iskitch.com/"

  livecheck do
    url "https://download.iskitch.com/direct/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on macos: :tahoe

  app "iSkitch.app"

  zap trash: [
    "~/Library/Application Scripts/com.colorvivo.iskitch.direct",
    "~/Library/Containers/com.colorvivo.iskitch.direct",
  ]
end
