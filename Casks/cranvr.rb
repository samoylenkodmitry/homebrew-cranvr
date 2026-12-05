cask "cranvr" do
  version "0.2.1"
  sha256 "b3038e062349fe1eb76820aa68cac80e9e64d19141c2be04f923538cf987ed6e"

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
