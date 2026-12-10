# The Homebrew formula of the reclaim CLI. The release workflow of the
# Foundation writes this file from the SHA256SUMS of the release. Do not
# change it by hand: the next release replaces it.
class Reclaim < Formula
  desc "Command-line interface of reclaim"
  homepage "https://github.com/mobile-club/reclaim-cli"
  version "0.46.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/mobile-club/reclaim-cli/releases/download/v0.46.0/reclaim-0.46.0-darwin-arm64.tar.gz"
      sha256 "b12c3f4005d3ad437e67cba4e89bc1baa98b10567b68b4950c00d9dc36bf32d5"
    end
    on_intel do
      url "https://github.com/mobile-club/reclaim-cli/releases/download/v0.46.0/reclaim-0.46.0-darwin-x64.tar.gz"
      sha256 "62bdde2fd5fd1ce90de3d3d8e0860b283b07e76941ebf458f175060b3f5fdcc7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mobile-club/reclaim-cli/releases/download/v0.46.0/reclaim-0.46.0-linux-arm64.tar.gz"
      sha256 "81bf21cd9aeaaad88e25eac6142653e4ae748f8f0d2b1766a94189dad77a4f89"
    end
    on_intel do
      url "https://github.com/mobile-club/reclaim-cli/releases/download/v0.46.0/reclaim-0.46.0-linux-x64.tar.gz"
      sha256 "4b3277b6546b757ded3f3b8e5f9df4dd5db12276fa17812425a236fe058d7272"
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
