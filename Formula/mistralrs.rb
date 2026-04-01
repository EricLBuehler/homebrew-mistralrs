class Mistralrs < Formula
  desc "Fast, flexible LLM inference."
  homepage "https://github.com/EricLBuehler/mistral.rs"
  license "MIT"

  # Updated automatically by CI
  url "https://github.com/EricLBuehler/mistral.rs/releases/download/VERSION/mistralrs-metal-aarch64-apple-darwin.tar.gz"
  sha256 "PLACEHOLDER"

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
