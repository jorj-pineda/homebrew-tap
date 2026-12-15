cask "yumuzip@nightly" do
  version "0.1.4"
  sha256 "8e266fbf745433caaa335a7bfbc82a8edca85ef131dc7d9ce8e15e53350e7a56"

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
