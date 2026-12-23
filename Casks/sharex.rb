cask "sharex" do
  arch arm: "arm64", intel: "x64"

  version "22.5.0.4"
  sha256 arm:   "751721d27375e2152b0a849b69da9ff8637fb5b0221715d0b81979c347e2bad8",
         intel: "174d5896111349cdd470ff81791b9502372a1646fe5bbdba8cf90630dc518958"

  url "https://github.com/AsyncFor/ShareOSX/releases/download/macos-v#{version}/ShareX-#{version}-macos-#{arch}.zip"
  name "ShareX"
  desc "Screen capture, screen recording and file sharing tool (unofficial build)"
  homepage "https://github.com/AsyncFor/ShareOSX"

  livecheck do
    url :url
    regex(/^macos-v(\d+(?:\.\d+)+)$/i)
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "ShareX.app"

  uninstall quit: "com.getsharex.ShareX"

  zap trash: [
    "~/Library/Application Support/ShareX",
    "~/Library/Caches/ShareX",
    "~/Library/Preferences/com.getsharex.ShareX.plist",
  ]

  caveats <<~EOS
    ShareX is not notarized by Apple, so macOS blocks it the first time.
    Open it once, then choose "Open Anyway" in
    System Settings > Privacy & Security.

    ShareX's built-in screen recorder needs macOS 14 or newer.
    Settings and screenshots stay in ~/Documents/ShareX.
  EOS
end
