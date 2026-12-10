# The Homebrew formula of the reclaim CLI. The release workflow of the
# Foundation writes this file from the SHA256SUMS of the release. Do not
# change it by hand: the next release replaces it.
class Reclaim < Formula
  desc "Command-line interface of reclaim"
  homepage "https://github.com/mobile-club/reclaim-cli"
  version "0.40.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/mobile-club/reclaim-cli/releases/download/v0.40.0/reclaim-0.40.0-darwin-arm64.tar.gz"
      sha256 "b5a5cadfa39ece4461aa338e5d9194865c68d254ab591fa7d69f7561791d00c3"
    end
    on_intel do
      url "https://github.com/mobile-club/reclaim-cli/releases/download/v0.40.0/reclaim-0.40.0-darwin-x64.tar.gz"
      sha256 "884ee46a373bd358ed3b10b7cf41c2cfd13fc7f6f7d920bbeaff52c6e969c37e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mobile-club/reclaim-cli/releases/download/v0.40.0/reclaim-0.40.0-linux-arm64.tar.gz"
      sha256 "a234c1032121e8139f820b11b11690ef716912670d21b937bdeafa22f490880a"
    end
    on_intel do
      url "https://github.com/mobile-club/reclaim-cli/releases/download/v0.40.0/reclaim-0.40.0-linux-x64.tar.gz"
      sha256 "49d1d8ec121346db4c1cd35c079c7251c9878c95a2184c840f5fb33261fba26c"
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
