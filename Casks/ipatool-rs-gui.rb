cask "ipatool-rs-gui" do
  version "0.3.6"
  sha256 "3a48760def600fd2ccbf0225bfddd42a10c46b6e0360eb488e2be2305c6e8ef7"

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
