class RebazeNightly < Formula
  desc "CLI tool to migrate projects to Bazel (nightly build)"
  homepage "https://github.com/albertocavalcante/rebaze"
  version "nightly-b361dbe"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/albertocavalcante/rebaze/releases/download/nightly/rebaze-darwin-arm64.tar.gz"
      sha256 "d27e1cc66b2fd4e6a781e745b92e9253a4f0f1c65654c283570873871b771a7c"
    else
      url "https://github.com/albertocavalcante/rebaze/releases/download/nightly/rebaze-darwin-amd64.tar.gz"
      sha256 "e9f80577d4e2e18d7dfad0e3ff89bb35cc07b16153262d8eae685b90d983d47b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/albertocavalcante/rebaze/releases/download/nightly/rebaze-linux-aarch64.tar.gz"
      sha256 "d521621702e606e631758fe2d3281a169a1cfe49f9de1814270a0ade55dae34f"
    else
      url "https://github.com/albertocavalcante/rebaze/releases/download/nightly/rebaze-linux-amd64.tar.gz"
      sha256 "a233d7a33cda8feb70b72063645f8433034a4ee76d0617edcd24ced390e9bb16"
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
