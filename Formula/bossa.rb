class Bossa < Formula
  desc "Unified CLI for managing dev environment - workspaces, refs, packages"
  homepage "https://github.com/albertocavalcante/bossa"
  url "https://github.com/albertocavalcante/bossa/releases/download/v0.1.1/bossa-darwin-arm64.tar.gz"
  sha256 "193d5a7c8e68c216d27275bd2e99df63a9db8435e97b0e95e59aef10f214a1c3"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "bossa"
  end

  test do
    system "#{bin}/bossa", "--version"
  end
end
