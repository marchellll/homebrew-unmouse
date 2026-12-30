cask "unmouse" do
  version "0.1.3"
  sha256 "6d144bcacf7d185c975287a4c665ee17ef32ed2f7fc900a659742c0fe16015f6"

  url "https://github.com/marchellll/unmouse/releases/download/v#{version}/Unmouse-#{version}.dmg"
  name "Unmouse"
  desc "Menu-bar app that drives the pointer from the keyboard"
  homepage "https://github.com/marchellll/unmouse"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :golden_gate

  app "Unmouse.app"

  zap trash: [
    "~/Library/Application Support/unmouse",
    "~/Library/Preferences/xyz.marchell.unmouse.plist",
  ]
end
