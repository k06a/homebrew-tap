class Macpow < Formula
  desc "Real-time power consumption monitor for Apple Silicon Macs"
  homepage "https://github.com/k06a/macpow"
  url "https://github.com/k06a/macpow/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "81d40a1f9afe4f56a8915e3ab85f8c199a1a4921013b0308e31e08cc94dac6e7"
  license "MIT"

  bottle do
    root_url "https://github.com/k06a/homebrew-tap/releases/download/macpow-0.2.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "483d5ea2b892482b8d9dce9a27f2a5804028584227a3fa95c634717c3909cb79"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "3b74a6b3fcb9c7f03bdacc56dd8e1d99de8723d626a0ae6f661e11ea19a8bdcb"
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
