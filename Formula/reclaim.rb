# The Homebrew formula of the reclaim CLI. The release workflow of the
# Foundation writes this file from the SHA256SUMS of the release. Do not
# change it by hand: the next release replaces it.
class Reclaim < Formula
  desc "Command-line interface of reclaim"
  homepage "https://github.com/mobile-club/reclaim-cli"
  version "0.43.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/mobile-club/reclaim-cli/releases/download/v0.43.0/reclaim-0.43.0-darwin-arm64.tar.gz"
      sha256 "87c32509d169df665acbe3b82d67c78e26d42f2f9de4526d44953072a397e7b3"
    end
    on_intel do
      url "https://github.com/mobile-club/reclaim-cli/releases/download/v0.43.0/reclaim-0.43.0-darwin-x64.tar.gz"
      sha256 "767bed2f4262f869a590447f4bcad587acce9907c83150c80d8207abc8b8cfcc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mobile-club/reclaim-cli/releases/download/v0.43.0/reclaim-0.43.0-linux-arm64.tar.gz"
      sha256 "bb6f9b379e0d6fec76b363ce1360c9be1927fe4fd203debbfd41703026a77390"
    end
    on_intel do
      url "https://github.com/mobile-club/reclaim-cli/releases/download/v0.43.0/reclaim-0.43.0-linux-x64.tar.gz"
      sha256 "3ee2fa23bfb3d403e631a20009fbcfad24c3149c5858ff27ad3c363f86f8f79a"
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
