# The Homebrew formula of the reclaim CLI. The release workflow of the
# Foundation writes this file from the SHA256SUMS of the release. Do not
# change it by hand: the next release replaces it.
class Reclaim < Formula
  desc "Command-line interface of reclaim"
  homepage "https://github.com/mobile-club/reclaim-cli"
  version "0.55.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/mobile-club/reclaim-cli/releases/download/v0.55.0/reclaim-0.55.0-darwin-arm64.tar.gz"
      sha256 "c28b2243b51538427f0c6ef05df96bdfe39c906d3457e1c38414dccf197f39d3"
    end
    on_intel do
      url "https://github.com/mobile-club/reclaim-cli/releases/download/v0.55.0/reclaim-0.55.0-darwin-x64.tar.gz"
      sha256 "d29a13b3562d70675a52865d9998b79eb16ecbb03018bb3911e79792f205abd1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mobile-club/reclaim-cli/releases/download/v0.55.0/reclaim-0.55.0-linux-arm64.tar.gz"
      sha256 "8158e6950e58605eeb7834606ae7107db87dba670c6a643fd3e5110f384b7f6a"
    end
    on_intel do
      url "https://github.com/mobile-club/reclaim-cli/releases/download/v0.55.0/reclaim-0.55.0-linux-x64.tar.gz"
      sha256 "7e149ec1a2ac023f540febe0c64c8911225a9b662648266a8f4064e2d7933c37"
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
