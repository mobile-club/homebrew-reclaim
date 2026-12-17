# The Homebrew formula of the reclaim CLI. The release workflow of the
# Foundation writes this file from the SHA256SUMS of the release. Do not
# change it by hand: the next release replaces it.
class Reclaim < Formula
  desc "Command-line interface of reclaim"
  homepage "https://github.com/mobile-club/reclaim-cli"
  version "0.50.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/mobile-club/reclaim-cli/releases/download/v0.50.0/reclaim-0.50.0-darwin-arm64.tar.gz"
      sha256 "eb3e6a0eb700e0a94e4f986ba6469e1d2330bb6877d6f155501f21345097c69e"
    end
    on_intel do
      url "https://github.com/mobile-club/reclaim-cli/releases/download/v0.50.0/reclaim-0.50.0-darwin-x64.tar.gz"
      sha256 "1f55f8ad1cf908696d1811379d18b8fd6ed5a680068b5c2fe228232dbdce3774"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mobile-club/reclaim-cli/releases/download/v0.50.0/reclaim-0.50.0-linux-arm64.tar.gz"
      sha256 "ec6ddd9b568ae4de0005ab7deaded14d0c45cecbb9369a86249519732d580cb6"
    end
    on_intel do
      url "https://github.com/mobile-club/reclaim-cli/releases/download/v0.50.0/reclaim-0.50.0-linux-x64.tar.gz"
      sha256 "d88745fae1bf33bf122a40f85cfc655a93e67fb5b69f0ded7bc39e72b351202c"
    end
  end

  # The tree of the archive goes whole into libexec, so the launcher finds
  # its own Node.js beside it. The mark file tells the CLI that Homebrew
  # installed it.
  def install
    libexec.install Dir["*"]
    (libexec/".install-channel").write "homebrew"
    bin.install_symlink libexec/"bin/reclaim"
    bash_completion.install libexec/"share/completions/reclaim.bash" => "reclaim"
    zsh_completion.install libexec/"share/completions/_reclaim"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/reclaim --version")
  end
end
