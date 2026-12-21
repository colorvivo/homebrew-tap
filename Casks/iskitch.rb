cask "iskitch" do
  version "2.1.1,41"
  sha256 "31a48bfd15cf883f21a4ca79d8b859336eb8c2d1742b53a205754a0858d56ac7"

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
