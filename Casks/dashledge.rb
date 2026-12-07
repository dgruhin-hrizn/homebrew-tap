cask "dashledge" do
  version "0.43.0"
  sha256 "3922ce3899b05c86ebb0af673e7cd07fdf171c0cfcf941452f0e3a73d1f05013"

  url "https://github.com/dgruhin-hrizn/dashledge/releases/download/v#{version}/Dashledge-v#{version}-macOS-arm64.zip",
      verified: "github.com/dgruhin-hrizn/dashledge/"
  name "Dashledge"
  desc "Live widgets for the desktop and the CORSAIR XENEON EDGE"
  homepage "https://dashledge.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on :macos

  app "Dashledge.app"

  zap trash: [
    "~/Library/Application Support/dev.edgeworkbench.desktop",
    "~/Library/Caches/dev.edgeworkbench.desktop",
    "~/Library/HTTPStorages/dev.edgeworkbench.desktop",
    "~/Library/Preferences/dev.edgeworkbench.desktop.plist",
    "~/Library/WebKit/dev.edgeworkbench.desktop",
  ]
end
