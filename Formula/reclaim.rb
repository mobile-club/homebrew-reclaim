# The Homebrew formula of the reclaim CLI. The release workflow of the
# Foundation writes this file from the SHA256SUMS of the release. Do not
# change it by hand: the next release replaces it.
class Reclaim < Formula
  desc "Command-line interface of reclaim"
  homepage "https://github.com/mobile-club/reclaim-cli"
  version "0.58.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/mobile-club/reclaim-cli/releases/download/v0.58.0/reclaim-0.58.0-darwin-arm64.tar.gz"
      sha256 "72aec3f5e514fae9e77aedacb2039e7b3a512233c2c648fd0bc3b6b344349cba"
    end
    on_intel do
      url "https://github.com/mobile-club/reclaim-cli/releases/download/v0.58.0/reclaim-0.58.0-darwin-x64.tar.gz"
      sha256 "3750a881fad694f10ae71fd1ab7888e745776ff066bf3b179bc29f3e681c366d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mobile-club/reclaim-cli/releases/download/v0.58.0/reclaim-0.58.0-linux-arm64.tar.gz"
      sha256 "eb79cd3639f997b2593b541777644cae58ebc1439fe96e1a85bf674805668389"
    end
    on_intel do
      url "https://github.com/mobile-club/reclaim-cli/releases/download/v0.58.0/reclaim-0.58.0-linux-x64.tar.gz"
      sha256 "50c7104f0fbe4f2288a0fd39e93e8ce233ba5d0d13ef0a9bba64f61a5a485b27"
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
