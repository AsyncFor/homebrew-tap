cask "sharex" do
  arch arm: "arm64", intel: "x64"

  version "22.5.0.5"
  sha256 arm:   "1888a3d9923912f4c3d9ae66773c13a14909c338df74d594984d99b9047ce069",
         intel: "26820f3c3055588cf1b1cddd6e9a49ca294b80f4e95be2838e299dcb1dfd2ce5"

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

  # The app is signed ad hoc and not notarized, so Gatekeeper would refuse to
  # open it while it is marked as downloaded.
  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "{{appdir}}/ShareX.app"],
        writable_paths: ["ShareX.app"],
        writable_base:  :appdir
  end

  uninstall quit: "com.getsharex.ShareX"

  zap trash: [
    "~/Library/Application Support/ShareX",
    "~/Library/Caches/ShareX",
    "~/Library/Preferences/com.getsharex.ShareX.plist",
  ]

  caveats <<~EOS
    ShareX is not notarized by Apple. This cask removes the quarantine mark
    after installing, so macOS opens it without its usual check.

    ShareX's built-in screen recorder needs macOS 14 or newer.
    Settings and screenshots stay in ~/Documents/ShareX.
  EOS
end
