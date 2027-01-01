# The Homebrew formula of the reclaim CLI. The release workflow of the
# Foundation writes this file from the SHA256SUMS of the release. Do not
# change it by hand: the next release replaces it.
class Reclaim < Formula
  desc "Command-line interface of reclaim"
  homepage "https://github.com/mobile-club/reclaim-cli"
  version "0.61.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/mobile-club/reclaim-cli/releases/download/v0.61.0/reclaim-0.61.0-darwin-arm64.tar.gz"
      sha256 "c5438f654958efad8ccc689214f7cac2b7ca81682461a6fb1f440b5e3d8a1ca9"
    end
    on_intel do
      url "https://github.com/mobile-club/reclaim-cli/releases/download/v0.61.0/reclaim-0.61.0-darwin-x64.tar.gz"
      sha256 "414c56174ac060435bcb84c9c6f5574bbb9a37773c5a4eddcde16b85011236f7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mobile-club/reclaim-cli/releases/download/v0.61.0/reclaim-0.61.0-linux-arm64.tar.gz"
      sha256 "72c7185c98b70279a5bbbe81fa86e3e4759b02b5fcc9865ef87ed4e9dbe0dcf7"
    end
    on_intel do
      url "https://github.com/mobile-club/reclaim-cli/releases/download/v0.61.0/reclaim-0.61.0-linux-x64.tar.gz"
      sha256 "739f0cfbe43da9727da465141762ab84f10d9f546adad13ae3f5435fb69ab1f8"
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
