cask "ipatool-rs-gui" do
  version "0.3.3"
  sha256 "cce4002740ce7cb761abfabd2b5cba34f6c2e46b600e73149a1c0a907ae1dbce"

  url "https://github.com/everettjf/ipatool-rs/releases/download/v#{version}/ipatool-rs-#{version}-gui-macos-arm64.zip"
  name "IPATOOL-RS"
  desc "Experimental native App Store and FairPlay desktop in Rust"
  homepage "https://github.com/everettjf/ipatool-rs"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+)$/i)
    strategy :github_releases do |json, regex|
      json.filter_map do |release|
        next if release["draft"] || release["prerelease"]

        version = release["tag_name"][regex, 1]
        next if version.nil?

        version if release["assets"].any? { |asset| asset["name"] == "ipatool-rs-#{version}-gui-macos-arm64.zip" }
      end
    end
  end

  depends_on arch: :arm64
  depends_on macos: :monterey

  app "IPATOOL-RS.app"

  caveats <<~EOS
    Protected FairPlay preparation requires macOS 13 or later and explicit
    administrator approval. Remove collection access in the app before
    uninstalling. Account state, downloads and private models are preserved.
  EOS
end
