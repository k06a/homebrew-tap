class Macpow < Formula
  desc "Real-time power consumption monitor for Apple Silicon Macs"
  homepage "https://github.com/k06a/macpow"
  url "https://github.com/k06a/macpow/archive/refs/tags/v0.3.0.tar.gz"
  sha256 "5afdf2cb96497eb7f6adbb2f6ee69e32654a0482db0bf6dd79bd6c73331c445d"
  license "MIT"

  bottle do
    root_url "https://github.com/k06a/homebrew-tap/releases/download/macpow-0.3.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "e4b9aac93854600671a436349c6b37a2ed0effa5c07851f81dafc63de234e9cf"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "5e9b61860f210b2e0e31896c241bf446d9854ea15057d3a3a6a56ce6047b2532"
  end

  depends_on "rust" => :build
  depends_on arch: :arm64
  depends_on :macos

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/macpow --version")
  end
end
