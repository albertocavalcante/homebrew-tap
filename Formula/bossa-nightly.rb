class BossaNightly < Formula
  desc "Unified CLI for managing dev environments (nightly build)"
  homepage "https://github.com/albertocavalcante/bossa"
  version "nightly-bc951b7"
  license "MIT"

  # Auto-updated by CI - do not edit manually
  on_macos do
    on_arm do
      url "https://github.com/albertocavalcante/bossa/releases/download/nightly/bossa-darwin-arm64.tar.gz"
      sha256 "277f0f2449a2c18a2221b99b6666a886082ec8875512a0f25b502b87bace3535"
    end
    on_intel do
      url "https://github.com/albertocavalcante/bossa/releases/download/nightly/bossa-darwin-amd64.tar.gz"
      sha256 "0bd1f9c0bc94b9116c64bc261c7dad113a548fc5b6a842f3c4d8890e0d88fcde"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/albertocavalcante/bossa/releases/download/nightly/bossa-linux-aarch64.tar.gz"
      sha256 "dfa224c09b225191a8f4b14dbe7eeb64cc1b166ae4595b643badb3c9dec36c3f"
    end
    on_intel do
      url "https://github.com/albertocavalcante/bossa/releases/download/nightly/bossa-linux-amd64.tar.gz"
      sha256 "f6c542b3b071e82c9dd0d2910f5a8aa5e7fb4e1eda81bc5546b2de604cd29776"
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
