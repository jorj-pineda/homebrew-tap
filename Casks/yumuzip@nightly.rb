cask "yumuzip@nightly" do
  version "0.2.1"
  sha256 "26633495c56585911cdb0fbdae2d01e0246a3fe11e2642abc391b2154cb8f636"

  url "https://github.com/jorj-pineda/YumuZip/releases/download/v#{version}/YumuZip-#{version}-macos-universal.dmg"
  name "YumuZip Nightly"
  desc "Light, native client for YouTube Music (nightly builds)"
  homepage "https://yumuzip.app/"

  # Like the app's Nightly channel: the highest version published, whether
  # a prerelease or a stable release.
  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+)$/i)
    strategy :github_releases do |json, regex|
      json.filter_map do |release|
        next if release["draft"]

        release["tag_name"]&.[](regex, 1)
      end
    end
  end

  # YumuZip updates itself from Settings > Updates.
  auto_updates true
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
