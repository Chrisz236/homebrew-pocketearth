cask "pocketearth-saver" do
  version "1.0.0"
  sha256 "290f39b6770d90b1f4d2fe1217922473c5ca2070c5445cb47fc8807cb1c9c379"

  url "https://data.pocketearth.app/download/PocketEarth-Saver-#{version}.dmg"
  name "PocketEarth Screen Saver"
  desc "Live Earth screen saver with real sunlight, city lights and clouds"
  homepage "https://pocketearth.app/"

  livecheck do
    url "https://pocketearth.app/screensaver/"
    regex(/PocketEarth-Saver[._-]v?(\d+(?:\.\d+)+)\.dmg/i)
  end

  depends_on arch: :arm64
  depends_on macos: ">= :tahoe"

  screen_saver "PocketEarth.saver"

  zap trash: "~/Library/Containers/com.apple.ScreenSaver.Engine.legacyScreenSaver/Data/Library/Application Support/PocketEarth"
end
