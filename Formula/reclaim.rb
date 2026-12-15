# The Homebrew formula of the reclaim CLI. The release workflow of the
# Foundation writes this file from the SHA256SUMS of the release. Do not
# change it by hand: the next release replaces it.
class Reclaim < Formula
  desc "Command-line interface of reclaim"
  homepage "https://github.com/mobile-club/reclaim-cli"
  version "0.49.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/mobile-club/reclaim-cli/releases/download/v0.49.0/reclaim-0.49.0-darwin-arm64.tar.gz"
      sha256 "a9a28dd56657fb939ee2ce71740de13349a16729be9dbd7ad080984320a171f0"
    end
    on_intel do
      url "https://github.com/mobile-club/reclaim-cli/releases/download/v0.49.0/reclaim-0.49.0-darwin-x64.tar.gz"
      sha256 "40a6722a2655f94cc0e56e0a8b483af58fee09c5955457c953daeb9710582a74"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mobile-club/reclaim-cli/releases/download/v0.49.0/reclaim-0.49.0-linux-arm64.tar.gz"
      sha256 "315046fda633822a9340936dc0ed93b24f0a67575cfc34b09b42f6b5ac2084f1"
    end
    on_intel do
      url "https://github.com/mobile-club/reclaim-cli/releases/download/v0.49.0/reclaim-0.49.0-linux-x64.tar.gz"
      sha256 "e4d405cfea0164273df3308e16c0b94fc2cb5a4cf8b329a217914e4a981fd53e"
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
