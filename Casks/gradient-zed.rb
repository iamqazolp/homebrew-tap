cask "gradient-zed" do
  arch arm: "aarch64"

  version "1.32.0"
  sha256 "7bdfb4e0b446149d1eec3d168f44f71221b97029b8e2bb2818d74e56f14e79e4"

  url "https://github.com/iamqazolp/gradient-zed/releases/download/gradient-v#{version}/GradientZed-#{arch}.dmg"
  name "Gradient Zed"
  desc "GPU-accelerated 4-corner radial aurora mesh fork of Zed"
  homepage "https://github.com/iamqazolp/gradient-zed"

  livecheck do
    url :url
    regex(/^gradient-v?(\d+(?:\.\d+)+)$/i)
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :monterey"

  app "Gradient Zed.app"
  binary "#{appdir}/Gradient Zed.app/Contents/MacOS/cli", target: "gradient-zed"

  # Ad-hoc signed community build: clear Gatekeeper quarantine automatically on install/upgrade
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/Gradient Zed.app"],
                   sudo: false
  end

  zap trash: [
    "~/Library/Caches/dev.iamqazolp.GradientZed",
    "~/Library/HTTPStorages/dev.iamqazolp.GradientZed",
    "~/Library/Preferences/dev.iamqazolp.GradientZed.plist",
    "~/Library/Saved Application State/dev.iamqazolp.GradientZed.savedState",
  ]
end
