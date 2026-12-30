# The Homebrew formula of the reclaim CLI. The release workflow of the
# Foundation writes this file from the SHA256SUMS of the release. Do not
# change it by hand: the next release replaces it.
class Reclaim < Formula
  desc "Command-line interface of reclaim"
  homepage "https://github.com/mobile-club/reclaim-cli"
  version "0.59.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/mobile-club/reclaim-cli/releases/download/v0.59.0/reclaim-0.59.0-darwin-arm64.tar.gz"
      sha256 "e0bf231bceb90b031b3111b7d8b95342deaeeb070c53ecf536b5e3a4d81d6424"
    end
    on_intel do
      url "https://github.com/mobile-club/reclaim-cli/releases/download/v0.59.0/reclaim-0.59.0-darwin-x64.tar.gz"
      sha256 "d286d9b3584956cbcc03ece063ec02482cffbe9e4c4d260ae16ea93fc2d1f1cf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mobile-club/reclaim-cli/releases/download/v0.59.0/reclaim-0.59.0-linux-arm64.tar.gz"
      sha256 "2bd2ffa841d6487665514a55bcc5ac705fbcbafd09f71657a96eb9e7f49ce114"
    end
    on_intel do
      url "https://github.com/mobile-club/reclaim-cli/releases/download/v0.59.0/reclaim-0.59.0-linux-x64.tar.gz"
      sha256 "21d645b7a5f33867b397acd601dec3e8f3edce88bc8f1fe4cc4da5c3b891a54a"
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
