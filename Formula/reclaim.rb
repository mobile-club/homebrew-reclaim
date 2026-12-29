# The Homebrew formula of the reclaim CLI. The release workflow of the
# Foundation writes this file from the SHA256SUMS of the release. Do not
# change it by hand: the next release replaces it.
class Reclaim < Formula
  desc "Command-line interface of reclaim"
  homepage "https://github.com/mobile-club/reclaim-cli"
  version "0.57.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/mobile-club/reclaim-cli/releases/download/v0.57.0/reclaim-0.57.0-darwin-arm64.tar.gz"
      sha256 "cb1418c88da1c49f03d73d944c8b3ec8eff218ec9888a41ff4409bb393df9b31"
    end
    on_intel do
      url "https://github.com/mobile-club/reclaim-cli/releases/download/v0.57.0/reclaim-0.57.0-darwin-x64.tar.gz"
      sha256 "051f6aedd4be5497417a5b4edecba3e34acc652ce2463cec962c9c4448c7197d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mobile-club/reclaim-cli/releases/download/v0.57.0/reclaim-0.57.0-linux-arm64.tar.gz"
      sha256 "03f735a9fe7c9cc9db033a1f50ce0d47073edacb8e1ec53b710c009458c7e697"
    end
    on_intel do
      url "https://github.com/mobile-club/reclaim-cli/releases/download/v0.57.0/reclaim-0.57.0-linux-x64.tar.gz"
      sha256 "09178897d2bd4c808cf808373fff2c70f5159e156724ca64f49c811d4e9f9388"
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
