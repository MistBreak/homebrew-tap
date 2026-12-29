cask "arko" do
  version "0.7.4"
  sha256 "540d3f50323115e1e52430300eed3988f1893f010f69273b699e9c3ffbeb888a"

  url "https://github.com/MistBreak/arko/releases/download/v#{version}/Arko-#{version}.dmg"
  name "Arko"
  desc "Open-source Chromium browser with a collapsible sidebar and built-in uBlock Origin"
  homepage "https://mistbreak.github.io/arko/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  conflicts_with cask: "arko@nightly"
  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "Arko.app"

  zap trash: [
    "~/Library/Application Support/Arko",
    "~/Library/Application Support/com.arko.browser",
    "~/Library/Caches/com.arko.browser",
    "~/Library/HTTPStorages/com.arko.browser",
    "~/Library/HTTPStorages/com.arko.browser.binarycookies",
    "~/Library/Preferences/com.arko.browser.plist",
    "~/Library/Saved Application State/com.arko.browser.savedState",
  ]
end
