cask "carryseed" do
  version "0.9.3"
  sha256 "a85c7048961ac446af31d08f0ac34d23ca1ad6e4573cb523a081e874a9ac6e8d"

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
