cask "yumuzip" do
  version "0.2.0"
  sha256 "3c3338d2aa9aa0f2819826745cb1adc8c8867d19762f9d42c4eb8bb385e547b2"

  url "https://github.com/jorj-pineda/YumuZip/releases/download/v#{version}/YumuZip-#{version}-macos-universal.dmg"
  name "YumuZip"
  desc "Light, native client for YouTube Music"
  homepage "https://yumuzip.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  # YumuZip updates itself from Settings > Updates.
  auto_updates true
  conflicts_with cask: "yumuzip@nightly"
  depends_on macos: :monterey

  app "YumuZip.app"

  zap trash: "~/Library/Application Support/Yumu"

  caveats <<~EOS
    YumuZip is not notarized yet. If macOS says it cannot verify the
    developer, open System Settings > Privacy & Security (on macOS 12,
    System Preferences > Security & Privacy > General) and click
    Open Anyway for YumuZip.
  EOS
end
