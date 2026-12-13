# Homebrew cask for Dusk Commander. The release workflow fills in VERSION and SHA256 and
# pushes the result to the tap (ejci/homebrew-tap) as Casks/dusk-commander.rb.
cask "dusk-commander" do
  version "0.1.1"
  sha256 "868cc30b57ecd0191c518c1d3cb56eec6450983ed4c09793c543306bc5340be6"

  url "https://github.com/ejci/dusk-commander/releases/download/v#{version}/DuskCommander-#{version}.zip"
  name "Dusk Commander"
  desc "GPU-accelerated two-pane file manager and developer cockpit"
  homepage "https://github.com/ejci/dusk-commander"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :ventura"

  app "Dusk Commander.app"
  binary "#{appdir}/Dusk Commander.app/Contents/MacOS/duskc"

  zap trash: [
    "~/.config/duskc",
    "~/Library/Application Support/Dusk Commander",
    "~/Library/Caches/Dusk Commander",
    "~/Library/Logs/Dusk Commander",
  ]
end
