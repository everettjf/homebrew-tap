cask "carryseed" do
  version "0.1.1"
  sha256 "b7951fdc6cffa2af3bdb7c5121456dff79bc976f1dea59da67e5c95ec9b10019"

  url "https://github.com/everettjf/carryseed/releases/download/v#{version}/Carryseed-#{version}-macos.zip"
  name "Carryseed"
  desc "Run unmodified iOS user space on an Apple Silicon Mac"
  homepage "https://carryseed.com/"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Carryseed.app"

  caveats <<~EOS
    Carryseed.app shows iOS from the Carryseed service, which runs in Docker and needs
    a one-time firmware setup. See https://carryseed.com/#getting-started
  EOS

  zap trash: [
    "~/Library/Preferences/dev.carryseed.panel.plist",
    "~/Library/Saved Application State/dev.carryseed.panel.savedState",
  ]
end
