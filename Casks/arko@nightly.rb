cask "arko@nightly" do
  version "0.7.1-nightly.4"
  sha256 "4fe83df1d9ce4b96d34e717ec68800ed4e2f27d70a9ce6f5e6ebb924cbb84edd"

  url "https://github.com/MistBreak/arko/releases/download/v#{version}/Arko-#{version}.dmg"
  name "Arko Nightly"
  desc "Nightly build of Arko, an open-source Chromium sidebar browser"
  homepage "https://mistbreak.github.io/arko/"

  livecheck do
    url "https://github.com/MistBreak/arko.git"
    regex(/^v?(\d+(?:\.\d+)+-nightly\.\d+)$/i)
  end

  auto_updates true
  conflicts_with cask: "arko"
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
