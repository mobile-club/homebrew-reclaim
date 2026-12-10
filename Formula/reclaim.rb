# The Homebrew formula of the reclaim CLI. The release workflow of the
# Foundation writes this file from the SHA256SUMS of the release. Do not
# change it by hand: the next release replaces it.
class Reclaim < Formula
  desc "Command-line interface of reclaim"
  homepage "https://github.com/mobile-club/reclaim-cli"
  version "0.45.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/mobile-club/reclaim-cli/releases/download/v0.45.0/reclaim-0.45.0-darwin-arm64.tar.gz"
      sha256 "7ceb0662b33baa4c90d05ba5c2a082b16d1c4d2051978dcba7ab2d78b70c1726"
    end
    on_intel do
      url "https://github.com/mobile-club/reclaim-cli/releases/download/v0.45.0/reclaim-0.45.0-darwin-x64.tar.gz"
      sha256 "a743d2bcecf41e585cd6e7f7064b3e7455b64dd463c89159d6a5258ddbf7d591"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mobile-club/reclaim-cli/releases/download/v0.45.0/reclaim-0.45.0-linux-arm64.tar.gz"
      sha256 "64a1e365918389adf7f91eefab7a9b938667be4e2464283e957585225ca35e27"
    end
    on_intel do
      url "https://github.com/mobile-club/reclaim-cli/releases/download/v0.45.0/reclaim-0.45.0-linux-x64.tar.gz"
      sha256 "1d84572e2f43d20c9686b2f711c1ef33df33e93032820831dfcf61b5e2e8b875"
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
