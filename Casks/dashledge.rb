cask "dashledge" do
  version "0.36.0"
  sha256 "69bfa9c78e80540413e547aa6fa070e5ac8387fb580260d073ceb0141080a0c4"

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
