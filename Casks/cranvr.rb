cask "cranvr" do
  version "0.1.16"
  sha256 "1607accf44fb8280d5548e12a554bf623b2eee238b01bc19ff325b0430037e9c"

  url "https://github.com/samoylenkodmitry/cranvr/releases/download/v#{version}/cranvr-#{version}.dmg"
  name "cranvr"
  desc "Stream Steam VR games and Mac displays from Apple Silicon to Meta Quest 3"
  homepage "https://github.com/samoylenkodmitry/cranvr"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "cranvr.app"

  zap trash: "~/Library/Application Support/cranvr"
end
