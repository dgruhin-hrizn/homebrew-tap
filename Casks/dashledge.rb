cask "dashledge" do
  version "0.35.0"
  sha256 "9ae507d694dfcd883565e1641d600b09d90103e46ff472eb268f65accfbf5508"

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
