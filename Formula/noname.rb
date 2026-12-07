class Noname < Formula
  desc "Calm, beautiful terminal front end for Claude Code"
  homepage "https://github.com/noname-tools/noname"
  version "0.3.0"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/noname-tools/noname/releases/download/v#{version}/noname-aarch64-apple-darwin.tar.gz"
      sha256 "ecab55efd3dd402806d45a37f2dfd625c6c1d80c33f735e0c30b1434d32ac4b8"
    end
    on_intel do
      url "https://github.com/noname-tools/noname/releases/download/v#{version}/noname-x86_64-apple-darwin.tar.gz"
      sha256 "290ecfee67a6b4616607edac9c42213f3f7d23f73ef21a8f4bb1b25ace2ce19f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/noname-tools/noname/releases/download/v#{version}/noname-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a576bd706bdd3de25d0dd67ab0388b87a8b92477732663fffff46d8a2a08ba67"
    end
    on_intel do
      url "https://github.com/noname-tools/noname/releases/download/v#{version}/noname-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1bbe93f2f930edbf963e77077f5fdf6b95a012ff82dc7ab0bd33fff7b260859a"
    end
  end

  def install
    bin.install "noname"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/noname --version")
  end
end
