cask "carryseed" do
  version "0.1.7"
  sha256 "abf74b887949816dcf288b24411aa981cb282811ffc69dee3347b00490fc327c"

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
