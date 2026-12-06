class Macpow < Formula
  desc "Real-time power consumption monitor for Apple Silicon Macs"
  homepage "https://github.com/k06a/macpow"
  url "https://github.com/k06a/macpow/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "81d40a1f9afe4f56a8915e3ab85f8c199a1a4921013b0308e31e08cc94dac6e7"
  license "MIT"

  bottle do
    root_url "https://github.com/k06a/homebrew-tap/releases/download/macpow-0.1.22"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "2fd70319ddcfece33bacf3d915c3e97353527b2786fb6f3a1bc42485f2b42256"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "5662578f0e843ee8aa6a878bb0b8459ffba2dec923c8ed0acaa9c54544881d3a"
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
