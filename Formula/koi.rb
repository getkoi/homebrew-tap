class Koi < Formula
  desc "Framework for long multi-session engineering projects"
  homepage "https://github.com/getkoi/koi"
  version "0.0.0"
  license "MIT"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/getkoi/koi/releases/download/v0.0.0/koi-v0.0.0-aarch64-apple-darwin.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    end
    on_intel do
      url "https://github.com/getkoi/koi/releases/download/v0.0.0/koi-v0.0.0-x86_64-apple-darwin.tar.gz"
      sha256 "0000000000000000000000000000000000000000000000000000000000000000"
    end
  end

  def install
    bin.install "koi", "yokai"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/koi --version")
    assert_match version.to_s, shell_output("#{bin}/yokai --version")
  end
end
