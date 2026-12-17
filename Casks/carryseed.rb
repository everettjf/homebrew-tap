cask "carryseed" do
  version "0.8.1"
  sha256 "a2e3fa303a41705aaddf4149cbdf66875640a7110a695b5a14fa69743104075b"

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
