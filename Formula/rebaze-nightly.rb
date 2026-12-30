class RebazeNightly < Formula
  desc "CLI tool to migrate projects to Bazel (nightly build)"
  homepage "https://github.com/albertocavalcante/rebaze"
  version "nightly-a234578"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/albertocavalcante/rebaze/releases/download/nightly/rebaze-darwin-arm64.tar.gz"
      sha256 "db733e5438a0488e093a0b03de8cf4c408815af9d1b179778a531742cc5646a5"
    else
      url "https://github.com/albertocavalcante/rebaze/releases/download/nightly/rebaze-darwin-amd64.tar.gz"
      sha256 "c6a38a8315393a041b0c31c53f4a680a750a166f4f23bb3b4b93c4ac607f02de"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/albertocavalcante/rebaze/releases/download/nightly/rebaze-linux-aarch64.tar.gz"
      sha256 "229c60ac2fc0afcf8075868be1120f1214f7d32e2328cf6989e4d79d7b20a54e"
    else
      url "https://github.com/albertocavalcante/rebaze/releases/download/nightly/rebaze-linux-amd64.tar.gz"
      sha256 "79f38b42acb028430db57687282de8071f928a671d6409e6ea852b9ede738a46"
    end
  end

  conflicts_with "rebaze", because: "both install rebaze binary"

  def install
    bin.install "rebaze"
  end

  test do
    assert_match "rebaze", shell_output("#{bin}/rebaze --version")
  end
end
