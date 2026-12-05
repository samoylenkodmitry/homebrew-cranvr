cask "cranvr" do
  version "0.2.0"
  sha256 "954cdd74e5d2309ebf86be87cc52873f6e3663ff5b5e7056345ebdfc9ef9ad38"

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
