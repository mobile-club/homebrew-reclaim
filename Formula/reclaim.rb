# The Homebrew formula of the reclaim CLI. The release workflow of the
# Foundation writes this file from the SHA256SUMS of the release. Do not
# change it by hand: the next release replaces it.
class Reclaim < Formula
  desc "Command-line interface of reclaim"
  homepage "https://github.com/mobile-club/reclaim-cli"
  version "0.53.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/mobile-club/reclaim-cli/releases/download/v0.53.0/reclaim-0.53.0-darwin-arm64.tar.gz"
      sha256 "2149ed40195402d7d0a27b1179f04dab04483d66df4e27e7cc8456a0081c003f"
    end
    on_intel do
      url "https://github.com/mobile-club/reclaim-cli/releases/download/v0.53.0/reclaim-0.53.0-darwin-x64.tar.gz"
      sha256 "cd1fd445bcb51244ea7b443151fb0259939c3e035dd3eb0d36787f7c8f5feace"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mobile-club/reclaim-cli/releases/download/v0.53.0/reclaim-0.53.0-linux-arm64.tar.gz"
      sha256 "33bbfcc2015756d5dc80edc35df1a4ddf4042982995585270778ceefc709588f"
    end
    on_intel do
      url "https://github.com/mobile-club/reclaim-cli/releases/download/v0.53.0/reclaim-0.53.0-linux-x64.tar.gz"
      sha256 "b0d49c4f976ad3383325892bdbeb5f2596c8554924ebf02205ed65600d2f1774"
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
