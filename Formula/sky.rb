class Sky < Formula
  desc "Format, lint, test and debug Starlark code"
  homepage "https://github.com/albertocavalcante/sky"
  version "0.1.0-rc.4"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/albertocavalcante/sky/releases/download/v#{version}/sky-tools-darwin-arm64.tar.gz"
      sha256 "b5391891f068b60e3b0a327cd9497052768e5e25fe3b77eef2e3973fe3e4e18c"
    end
    on_intel do
      url "https://github.com/albertocavalcante/sky/releases/download/v#{version}/sky-tools-darwin-amd64.tar.gz"
      sha256 "714eafa31dc02825b580b941ba3e67698feab11f599cb9ce8ed6a3c859a08609"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/albertocavalcante/sky/releases/download/v#{version}/sky-tools-linux-arm64.tar.gz"
      sha256 "a00204c762e2ac2bf18812cb84931416b273079ea9ece0d6840ee9d6e40c0159"
    end
    on_intel do
      url "https://github.com/albertocavalcante/sky/releases/download/v#{version}/sky-tools-linux-amd64.tar.gz"
      sha256 "79a4bc467818d133ede7310cba77fdc2fdb4e056736ce5c025b84993535a277b"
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
    system bin/"sky", "new", "hello"
    cd "hello" do
      assert_match "2 passed, 0 failed", shell_output("#{bin}/sky test")
    end
  end
end
