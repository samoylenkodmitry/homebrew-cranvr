cask "cranvr" do
  version "0.3.1"
  sha256 "34645d5ab652056a49a99a6758c31757b69fb9ccbaf53038dc780b68613b5a2e"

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
