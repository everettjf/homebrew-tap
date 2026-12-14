cask "carryseed" do
  version "0.1.0"
  sha256 "326cdd4f87f9fdfc4be0f2cc9193663f7487d3fa6d85ae41b253c7617ff92c46"

  url "https://github.com/everettjf/carryseed/releases/download/v#{version}/Carryseed-#{version}-macos.zip"
  name "Carryseed"
  desc "Run unmodified iOS user space without CPU emulation"
  homepage "https://carryseed.com/"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Carryseed.app"

  zap trash: [
    "~/Library/Preferences/dev.carryseed.panel.plist",
    "~/Library/Saved Application State/dev.carryseed.panel.savedState",
  ]

  caveats <<~EOS
    Carryseed.app shows iOS from the Carryseed service, which runs in Docker and needs
    a one-time firmware setup. See https://carryseed.com/#getting-started
  EOS
end
