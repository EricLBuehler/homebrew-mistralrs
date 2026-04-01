class Mistralrs < Formula
  desc "Fast, flexible LLM inference."
  homepage "https://github.com/EricLBuehler/mistral.rs"
  license "MIT"
  version "0.7.1-brew-test"
  url "https://github.com/EricLBuehler/mistral.rs/releases/download/v0.7.1-brew-test/mistralrs-metal-aarch64-apple-darwin.tar.gz"
  sha256 "a6bd424b91d4cce22be98a3cc5fd2319b87841eb710555acae5e4c2b1849df77"

  depends_on "ffmpeg"
  depends_on :macos
  depends_on arch: :arm64

  def install
    bin.install "mistralrs"
  end

  test do
    assert_match "mistralrs", shell_output("#{bin}/mistralrs --help")
  end
end
