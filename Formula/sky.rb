class Sky < Formula
  desc "Format, lint, test and debug Starlark code"
  homepage "https://github.com/albertocavalcante/sky"
  version "0.1.0-rc.3"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/albertocavalcante/sky/releases/download/v#{version}/sky-tools-darwin-arm64.tar.gz"
      sha256 "7f6a26b15d6a8163520c1eb0f913b67b39bd1650b18ac2957ee8258544ec2ad2"
    end
    on_intel do
      url "https://github.com/albertocavalcante/sky/releases/download/v#{version}/sky-tools-darwin-amd64.tar.gz"
      sha256 "884ef39a702605cf3785b0085de1380eff59746092a48f92157841225061768e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/albertocavalcante/sky/releases/download/v#{version}/sky-tools-linux-arm64.tar.gz"
      sha256 "1787d16c9a716656b2947d9fc85837ad62d2dce24b7a45468cecc348a658fd58"
    end
    on_intel do
      url "https://github.com/albertocavalcante/sky/releases/download/v#{version}/sky-tools-linux-amd64.tar.gz"
      sha256 "b232e2106bd1ae685c9665ae846d5137252039c008b2bf768d27800044239b09"
    end
  end

  def install
    bin.install Dir["sky*"]
    doc.install "ThirdPartyNotices.txt"
  end

  test do
    assert_match "sky v#{version} ", shell_output("#{bin}/sky version")
    assert_match "skyls v#{version} ", shell_output("#{bin}/skyls -version")
    assert_equal "42", shell_output("#{bin}/sky repl -e '6 * 7'").strip
  end
end
