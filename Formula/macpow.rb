class Macpow < Formula
  desc "Real-time power consumption monitor for Apple Silicon Macs"
  homepage "https://github.com/k06a/macpow"
  url "https://github.com/k06a/macpow/archive/refs/tags/v0.1.22.tar.gz"
  sha256 "ebbb10c734b947db20a026b61dff8e3fd8273f31fc8fc96010e5cc39efee519d"
  license "MIT"

  bottle do
    root_url "https://github.com/k06a/homebrew-tap/releases/download/macpow-0.1.21"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:   "8d7ac6f058e8f87fdfa12c9461fad8edc62b67db638a7c5c09218b54e62978c5"
    sha256 cellar: :any_skip_relocation, arm64_sequoia: "c49d4a3df7ab31122dfcf288747e16743d89fcea4e82cb0e72ae1b423894b371"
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
