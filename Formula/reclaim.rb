# The Homebrew formula of the reclaim CLI. The release workflow of the
# Foundation writes this file from the SHA256SUMS of the release. Do not
# change it by hand: the next release replaces it.
class Reclaim < Formula
  desc "Command-line interface of reclaim"
  homepage "https://github.com/mobile-club/reclaim-cli"
  version "0.42.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/mobile-club/reclaim-cli/releases/download/v0.42.0/reclaim-0.42.0-darwin-arm64.tar.gz"
      sha256 "e056dfbe3821073fcf5df9fadf8b40a35658dbf0a926df5c762008d24d8886a4"
    end
    on_intel do
      url "https://github.com/mobile-club/reclaim-cli/releases/download/v0.42.0/reclaim-0.42.0-darwin-x64.tar.gz"
      sha256 "a85919d8a4398e4a7ac42785354d5e54c64b5037c8a68155a95ab4845ff7cbb7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mobile-club/reclaim-cli/releases/download/v0.42.0/reclaim-0.42.0-linux-arm64.tar.gz"
      sha256 "99f969511c205d7c681766ec9ce079ebe06ed6f2b9746cfc7aabf4c4c3bc1476"
    end
    on_intel do
      url "https://github.com/mobile-club/reclaim-cli/releases/download/v0.42.0/reclaim-0.42.0-linux-x64.tar.gz"
      sha256 "34afd8f577c1455dbc35e19147535a10217dc67e2c381d1144d399531e707728"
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
