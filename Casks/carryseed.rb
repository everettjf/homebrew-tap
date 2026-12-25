cask "carryseed" do
  version "0.16.1"
  sha256 "b3c1accb0d73e587f82a4b88e3675b45571119e42369798fdcbe3dae85c7993b"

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
