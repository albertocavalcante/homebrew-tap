class BossaNightly < Formula
  desc "Unified CLI for managing dev environments (nightly build)"
  homepage "https://github.com/albertocavalcante/bossa"
  version "nightly-bc951b7"
  license "MIT"

  # Auto-updated by CI - do not edit manually
  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/albertocavalcante/bossa/releases/download/nightly-bc951b7/bossa-darwin-arm64.tar.gz"
      sha256 "277f0f2449a2c18a2221b99b6666a886082ec8875512a0f25b502b87bace3535"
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
