cask "carryseed" do
  version "0.13.2"
  sha256 "b566ad7e5ca904eabe4c1016e6c2eaf69c1175b75734390f2ac4571e36599046"

  url "https://github.com/everettjf/carryseed/releases/download/v#{version}/Carryseed-#{version}-macos.zip"
  name "Carryseed"
  desc "Run unmodified iOS user space without CPU emulation"
  homepage "https://carryseed.com/"

  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "Carryseed.app"
  # The command agents connect through (carryseed mcp).
  binary "#{appdir}/Carryseed.app/Contents/MacOS/carryseed"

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
