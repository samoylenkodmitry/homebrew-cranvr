cask "cranvr" do
  version "0.3.0"
  sha256 "e68139258b68d8e562ebccb8790f78e8304f5c5854de8106a5e8202597e1a08a"

  url "https://github.com/samoylenkodmitry/cranvr/releases/download/v#{version}/cranvr-#{version}.dmg"
  name "cranvr"
  desc "Stream Steam VR games and desktop displays to Meta Quest 3"
  homepage "https://github.com/samoylenkodmitry/cranvr"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "cranvr.app"

  zap trash: "~/Library/Application Support/cranvr"
end
