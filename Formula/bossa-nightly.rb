class BossaNightly < Formula
  desc "Unified CLI for managing dev environments (nightly build)"
  homepage "https://github.com/albertocavalcante/bossa"
  version "nightly-c5ad96c"
  license "MIT"

  # Auto-updated by CI - do not edit manually
  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/albertocavalcante/bossa/releases/download/nightly-c5ad96c/bossa-darwin-arm64.tar.gz"
      sha256 "ff1587962d930191ae7bfd76e6a66cae669beb690d0ba9db56ba92db81e2f8c2"
    else
      url ""
      sha256 ""
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url ""
      sha256 ""
    else
      url ""
      sha256 ""
    end
  end

  conflicts_with "bossa", because: "both install `bossa` binary"

  def install
    bin.install "bossa"
  end

  test do
    assert_match "bossa", shell_output("#{bin}/bossa --version")
  end
end
