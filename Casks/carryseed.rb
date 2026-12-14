cask "carryseed" do
  version "0.1.5"
  sha256 "d1993c6fd318b31e7afdcb4631a3149268a305b07e76d8df0f00de5212748a2d"

  url "https://github.com/everettjf/carryseed/releases/download/v#{version}/Carryseed-#{version}-macos.zip"
  name "Carryseed"
  desc "Run unmodified iOS user space without CPU emulation"
  homepage "https://carryseed.com/"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Carryseed.app"

  zap trash: [
    "~/Library/Application Support/Carryseed",
    "~/Library/Logs/Carryseed",
    "~/Library/Preferences/dev.carryseed.panel.plist",
    "~/Library/Saved Application State/dev.carryseed.panel.savedState",
  ]

  caveats <<~EOS
    Carryseed runs iOS in its own Linux VM; nothing else needs installing. The first
    start downloads about 11 GB of firmware from Apple and takes a few minutes.
  EOS
end
