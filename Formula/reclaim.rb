# The Homebrew formula of the reclaim CLI. The release workflow of the
# Foundation writes this file from the SHA256SUMS of the release. Do not
# change it by hand: the next release replaces it.
class Reclaim < Formula
  desc "Command-line interface of reclaim"
  homepage "https://github.com/mobile-club/reclaim-cli"
  version "0.47.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/mobile-club/reclaim-cli/releases/download/v0.47.0/reclaim-0.47.0-darwin-arm64.tar.gz"
      sha256 "1fff0ffba247fe9b8d1e981abd7f1baaf863b52c16e4c2e8a1b79f0accf9c775"
    end
    on_intel do
      url "https://github.com/mobile-club/reclaim-cli/releases/download/v0.47.0/reclaim-0.47.0-darwin-x64.tar.gz"
      sha256 "3ff8a666b618ad60b476a07769880113424327fbe465e33a84e3cee9f03d2e24"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mobile-club/reclaim-cli/releases/download/v0.47.0/reclaim-0.47.0-linux-arm64.tar.gz"
      sha256 "b8d1c8bd37f2c1b763ab086ccd970ae38299cb2be385328b95e16d172da2c141"
    end
    on_intel do
      url "https://github.com/mobile-club/reclaim-cli/releases/download/v0.47.0/reclaim-0.47.0-linux-x64.tar.gz"
      sha256 "d6c20670be7751203e24d101d9901f0aa989b124af94644a2e0891274b34a6f9"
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
