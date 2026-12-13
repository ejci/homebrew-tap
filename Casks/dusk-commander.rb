# Homebrew cask for Dusk Commander. The release workflow fills in VERSION and SHA256 and
# pushes the result to the tap (ejci/homebrew-tap) as Casks/dusk-commander.rb.
cask "dusk-commander" do
  version "0.1.0"
  sha256 "bc32411d598de54f71a8ec94f9a4ede00c0d2e0ed03be2211657320ef231e01d"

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
