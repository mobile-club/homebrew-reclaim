# The Homebrew formula of the reclaim CLI. The release workflow of the
# Foundation writes this file from the SHA256SUMS of the release. Do not
# change it by hand: the next release replaces it.
class Reclaim < Formula
  desc "Command-line interface of reclaim"
  homepage "https://github.com/mobile-club/reclaim-cli"
  version "0.39.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/mobile-club/reclaim-cli/releases/download/v0.39.0/reclaim-0.39.0-darwin-arm64.tar.gz"
      sha256 "cad22029556a22d2273b39a375618eea5aa13e0e94d9afe81e1ee327e8528b9c"
    end
    on_intel do
      url "https://github.com/mobile-club/reclaim-cli/releases/download/v0.39.0/reclaim-0.39.0-darwin-x64.tar.gz"
      sha256 "d0463f1a21ce3b74c7abfa69a7a937da748a52bda15d4f7c3ca961ec9999c629"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mobile-club/reclaim-cli/releases/download/v0.39.0/reclaim-0.39.0-linux-arm64.tar.gz"
      sha256 "d7174bdbab59710c25e72c64ad849d32c1f304ef9a4c5df91033050352023f3c"
    end
    on_intel do
      url "https://github.com/mobile-club/reclaim-cli/releases/download/v0.39.0/reclaim-0.39.0-linux-x64.tar.gz"
      sha256 "332dd384921f32d9c64854ebc64c2dcef2bee4b220051cfc9c135a3f55284083"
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
