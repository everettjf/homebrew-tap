class IpatoolRs < Formula
  desc "Experimental Rust rewrite of App Store and FairPlay command-line tools"
  homepage "https://github.com/everettjf/ipatool-rs"
  url "https://github.com/everettjf/ipatool-rs/releases/download/v0.7.0/ipatool-rs-0.7.0-macos-arm64.tar.gz"
  sha256 "5c2de220191967ea57d172049130f4ad07d1378e43a239a258b656cc8b0d1bc2"
  license all_of: ["MIT", "Apache-2.0"]

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "ipatool-rs"
    pkgshare.install "LICENSE", "NOTICE", "licenses"
  end

  test do
    assert_match "0.7.0", shell_output("#{bin}/ipatool-rs --version")
    assert_match "search", shell_output("#{bin}/ipatool-rs --help")
    assert_match '"protocol":1', shell_output("#{bin}/ipatool-rs integration-info")
  end
end
