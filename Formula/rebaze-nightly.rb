class RebazeNightly < Formula
  desc "CLI tool to migrate projects to Bazel (nightly build)"
  homepage "https://github.com/albertocavalcante/rebaze"
  version "nightly-146eae0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/albertocavalcante/rebaze/releases/download/nightly/rebaze-darwin-arm64.tar.gz"
      sha256 "2393d0f2cd44347437603df7b912d7a0da34cf2b3eda6e09762fb4e7bc72e00d"
    else
      url "https://github.com/albertocavalcante/rebaze/releases/download/nightly/rebaze-darwin-amd64.tar.gz"
      sha256 "8e4e9e82040162f0720d05381d1babbca93e9083fcfe6f336916e5ae9871bac8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/albertocavalcante/rebaze/releases/download/nightly/rebaze-linux-aarch64.tar.gz"
      sha256 "52f940127a494dc1b9a4f0a8a23cd9c168f57d379137f8d83ed40964bf028559"
    else
      url "https://github.com/albertocavalcante/rebaze/releases/download/nightly/rebaze-linux-amd64.tar.gz"
      sha256 "9b722ff1d8d06e475ceda12ed26409de5ca8f03318d74855467ab498fb43d264"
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
