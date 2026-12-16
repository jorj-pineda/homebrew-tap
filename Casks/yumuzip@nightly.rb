cask "yumuzip@nightly" do
  version "0.1.5"
  sha256 "eb92f73d0f56a1b244d194053b59e0cc347fe594ca0b88012735eddc0c39b78c"

  url "https://github.com/jorj-pineda/YumuZip/releases/download/v#{version}/YumuZip-#{version}-macos-universal.dmg"
  name "YumuZip Nightly"
  desc "Light, native client for YouTube Music (nightly builds)"
  homepage "https://yumuzip.app/"

  # Nightlies are published GitHub prereleases.
  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+)$/i)
    strategy :github_releases do |json, regex|
      json.filter_map do |release|
        next if release["draft"] || !release["prerelease"]

        release["tag_name"]&.[](regex, 1)
      end
    end
  end

  conflicts_with cask: "yumuzip"
  depends_on macos: :monterey

  app "YumuZip.app"

  zap trash: "~/Library/Application Support/Yumu"

  caveats <<~EOS
    YumuZip is not notarized yet. If macOS says it cannot verify the
    developer, open System Settings > Privacy & Security (on macOS 12,
    System Preferences > Security & Privacy > General) and click
    Open Anyway for YumuZip.

    To get nightlies from inside the app too, choose Nightly under
    Settings > Updates.
  EOS
end
