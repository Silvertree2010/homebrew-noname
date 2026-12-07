class Noname < Formula
  desc "Calm, beautiful terminal front end for Claude Code"
  homepage "https://github.com/noname-tools/noname"
  version "0.2.43"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/noname-tools/noname/releases/download/v#{version}/noname-aarch64-apple-darwin.tar.gz"
      sha256 "657a568c1741aada9ebbbf567a85df3789912fe3321fbd5e84f2bee86a5b95dc"
    end
    on_intel do
      url "https://github.com/noname-tools/noname/releases/download/v#{version}/noname-x86_64-apple-darwin.tar.gz"
      sha256 "37e7d10a71deaa55f4d5b9ca1b706b564dfec956791a7a131355c7ed565fc775"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/noname-tools/noname/releases/download/v#{version}/noname-aarch64-unknown-linux-musl.tar.gz"
      sha256 "6bb4b636b56b905c98b74eb3bb545b8dd7c434a60a588c58244ed408aba6a257"
    end
    on_intel do
      url "https://github.com/noname-tools/noname/releases/download/v#{version}/noname-x86_64-unknown-linux-musl.tar.gz"
      sha256 "5cc4b662b9e1ac62be385e0fdcffea6d0638b3f83f13f571f1dfff4a0f964798"
    end
  end

  def install
    bin.install "noname"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/noname --version")
  end
end
