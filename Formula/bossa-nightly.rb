class BossaNightly < Formula
  desc "Unified CLI for managing dev environments (nightly build)"
  homepage "https://github.com/albertocavalcante/bossa"
  version "nightly-c852e10"
  license "MIT"

  # Auto-updated by CI - do not edit manually
  on_macos do
    on_arm do
      url "https://github.com/albertocavalcante/bossa/releases/download/nightly/bossa-darwin-arm64.tar.gz"
      sha256 "9cf6de52b432ca5808cf82f9e448232ef155c9da97667e744e4e4e56cae64e20"
    end
    on_intel do
      url "https://github.com/albertocavalcante/bossa/releases/download/nightly/bossa-darwin-amd64.tar.gz"
      sha256 "57c3e4aaf7daddf190c892c9df092d0c342220fd808378bc7628c83201ab257f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/albertocavalcante/bossa/releases/download/nightly/bossa-linux-aarch64.tar.gz"
      sha256 "5d5bad5f9dde6a9b4f093840685c087df357cbe528a3c675c7f2b6bf6fd8b7ab"
    end
    on_intel do
      url "https://github.com/albertocavalcante/bossa/releases/download/nightly/bossa-linux-amd64.tar.gz"
      sha256 "077bc03024dbfeb97d5828405bc470fc2327de41d06a8dc9df684083688f784e"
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
