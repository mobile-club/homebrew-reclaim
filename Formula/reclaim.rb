# The Homebrew formula of the reclaim CLI. The release workflow of the
# Foundation writes this file from the SHA256SUMS of the release. Do not
# change it by hand: the next release replaces it.
class Reclaim < Formula
  desc "Command-line interface of reclaim"
  homepage "https://github.com/mobile-club/reclaim-cli"
  version "0.56.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/mobile-club/reclaim-cli/releases/download/v0.56.0/reclaim-0.56.0-darwin-arm64.tar.gz"
      sha256 "2a1f2d6770bb70575dcebdd326a6f65cfc40a957f0839d94dc68889f495accdc"
    end
    on_intel do
      url "https://github.com/mobile-club/reclaim-cli/releases/download/v0.56.0/reclaim-0.56.0-darwin-x64.tar.gz"
      sha256 "9801da97067481ef225df0bdea8504a5aeaa2231ed4d2e05dea1c540931115c1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mobile-club/reclaim-cli/releases/download/v0.56.0/reclaim-0.56.0-linux-arm64.tar.gz"
      sha256 "54ca42835564aeb75a20767029e8143821010f0fc5a54f5bb7fe9ba68025e635"
    end
    on_intel do
      url "https://github.com/mobile-club/reclaim-cli/releases/download/v0.56.0/reclaim-0.56.0-linux-x64.tar.gz"
      sha256 "0a65fab5b019286a8591a6be0e6b4e7605a3efa34358cbfcc2641691dae9782d"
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
