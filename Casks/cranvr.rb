cask "cranvr" do
  version "0.2.2"
  sha256 "7d34cf341197bd78cd7c351cd1fc4c2147b2e9336fd84b5e52acfc274ea6ce0c"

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
