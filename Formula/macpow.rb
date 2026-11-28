class Macpow < Formula
  desc "Real-time power consumption monitor for Apple Silicon Macs"
  homepage "https://github.com/k06a/macpow"
  url "https://github.com/k06a/macpow/archive/refs/tags/v0.1.22.tar.gz"
  sha256 "ebbb10c734b947db20a026b61dff8e3fd8273f31fc8fc96010e5cc39efee519d"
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
    assert_match "macpow", shell_output("#{bin}/macpow --help")
  end
end
