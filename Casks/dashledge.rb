cask "dashledge" do
  version "0.30.0"
  sha256 "d2fa8d43ab48dcceb51e4cb702026223c2b1fa4d55486e8e92ca45a8cbda974b"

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
