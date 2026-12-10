# The Homebrew formula of the reclaim CLI. The release workflow of the
# Foundation writes this file from the SHA256SUMS of the release. Do not
# change it by hand: the next release replaces it.
class Reclaim < Formula
  desc "Command-line interface of reclaim"
  homepage "https://github.com/mobile-club/reclaim-cli"
  version "0.41.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/mobile-club/reclaim-cli/releases/download/v0.41.0/reclaim-0.41.0-darwin-arm64.tar.gz"
      sha256 "8a79e91312b9e3bbc58d3392bc2333d45f82f02390d25720d0b4c1e3e7a8975a"
    end
    on_intel do
      url "https://github.com/mobile-club/reclaim-cli/releases/download/v0.41.0/reclaim-0.41.0-darwin-x64.tar.gz"
      sha256 "4db4b94e82b9ef6dc2e431e4d6d82ccb6b63061fcd8e83f7b9e545a6e3b83d1d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mobile-club/reclaim-cli/releases/download/v0.41.0/reclaim-0.41.0-linux-arm64.tar.gz"
      sha256 "acaf681705077f9520284a031534acb7f618258433b1e6774c7abe6fbdecb48d"
    end
    on_intel do
      url "https://github.com/mobile-club/reclaim-cli/releases/download/v0.41.0/reclaim-0.41.0-linux-x64.tar.gz"
      sha256 "975a35f13afbfe97b9bf57995ed2b0fd477e864709ee36e8990c65777abea2fb"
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
