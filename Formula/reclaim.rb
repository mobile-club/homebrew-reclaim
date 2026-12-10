# The Homebrew formula of the reclaim CLI. The release workflow of the
# Foundation writes this file from the SHA256SUMS of the release. Do not
# change it by hand: the next release replaces it.
class Reclaim < Formula
  desc "Command-line interface of reclaim"
  homepage "https://github.com/mobile-club/reclaim-cli"
  version "0.44.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/mobile-club/reclaim-cli/releases/download/v0.44.0/reclaim-0.44.0-darwin-arm64.tar.gz"
      sha256 "e6255f3f0549dc49d791c51df5684724a01671add8f62641a4f86babba14c95e"
    end
    on_intel do
      url "https://github.com/mobile-club/reclaim-cli/releases/download/v0.44.0/reclaim-0.44.0-darwin-x64.tar.gz"
      sha256 "e73f105ed50b4a3fdbc7e0106e71ea7d31687a3ea2e1c54d45da5c7f9e21a822"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mobile-club/reclaim-cli/releases/download/v0.44.0/reclaim-0.44.0-linux-arm64.tar.gz"
      sha256 "72d62430cc12dce243181652defb5d8ba7be036270c4e500acd3b6742a60a1de"
    end
    on_intel do
      url "https://github.com/mobile-club/reclaim-cli/releases/download/v0.44.0/reclaim-0.44.0-linux-x64.tar.gz"
      sha256 "671b6e55da4179bdef619ea4c688c4c1ba78b1201952d4ad7740ac01d821bb47"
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
