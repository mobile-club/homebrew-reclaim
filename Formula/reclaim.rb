# The Homebrew formula of the reclaim CLI. The release workflow of the
# Foundation writes this file from the SHA256SUMS of the release. Do not
# change it by hand: the next release replaces it.
class Reclaim < Formula
  desc "Command-line interface of reclaim"
  homepage "https://github.com/mobile-club/reclaim-cli"
  version "0.52.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/mobile-club/reclaim-cli/releases/download/v0.52.0/reclaim-0.52.0-darwin-arm64.tar.gz"
      sha256 "782b318c30d47e81e356d10953f15d7ac0f53a3983b4676e38c669564dc8bd6e"
    end
    on_intel do
      url "https://github.com/mobile-club/reclaim-cli/releases/download/v0.52.0/reclaim-0.52.0-darwin-x64.tar.gz"
      sha256 "89c23b211dc0d9fbe1d410cc9fb6d1d9ca89b7f3f296c1849194dd53a1636b8e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mobile-club/reclaim-cli/releases/download/v0.52.0/reclaim-0.52.0-linux-arm64.tar.gz"
      sha256 "aacb59f2ff789cdd1ee94fcb5e218145681ed7370360eb67dd47f519ddd81064"
    end
    on_intel do
      url "https://github.com/mobile-club/reclaim-cli/releases/download/v0.52.0/reclaim-0.52.0-linux-x64.tar.gz"
      sha256 "2087c7f376432935744f6065228afa8cc7ca3ad403781e586c0fc481ba57d009"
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
