# The Homebrew formula of the reclaim CLI. The release workflow of the
# Foundation writes this file from the SHA256SUMS of the release. Do not
# change it by hand: the next release replaces it.
class Reclaim < Formula
  desc "Command-line interface of reclaim"
  homepage "https://github.com/mobile-club/reclaim-cli"
  version "0.48.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/mobile-club/reclaim-cli/releases/download/v0.48.0/reclaim-0.48.0-darwin-arm64.tar.gz"
      sha256 "ddceee0dcde6b1dc0a9c56526e8147fe8aebaac33a5a28696292e10a0b83c723"
    end
    on_intel do
      url "https://github.com/mobile-club/reclaim-cli/releases/download/v0.48.0/reclaim-0.48.0-darwin-x64.tar.gz"
      sha256 "e26b0017b596254b521b8b66000bd9cdea4350521813ba652a03b8962a34445b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mobile-club/reclaim-cli/releases/download/v0.48.0/reclaim-0.48.0-linux-arm64.tar.gz"
      sha256 "84978f0dd3470b9c9ad11b3f726be03a38254db594bb551ab8f357d37630e75b"
    end
    on_intel do
      url "https://github.com/mobile-club/reclaim-cli/releases/download/v0.48.0/reclaim-0.48.0-linux-x64.tar.gz"
      sha256 "ade47990778e7a3e7a5d12b749b24fccc1426921d5fd6169254b46fd7b4fc66e"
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
