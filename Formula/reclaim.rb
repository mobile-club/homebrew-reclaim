# The Homebrew formula of the reclaim CLI. The release workflow of the
# Foundation writes this file from the SHA256SUMS of the release. Do not
# change it by hand: the next release replaces it.
class Reclaim < Formula
  desc "Command-line interface of reclaim"
  homepage "https://github.com/mobile-club/reclaim-cli"
  version "0.37.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/mobile-club/reclaim-cli/releases/download/v0.37.0/reclaim-0.37.0-darwin-arm64.tar.gz"
      sha256 "dcbe6b3716f8ca18841eedd45ce5659ac8935df9b3775d953c14a009639214c3"
    end
    on_intel do
      url "https://github.com/mobile-club/reclaim-cli/releases/download/v0.37.0/reclaim-0.37.0-darwin-x64.tar.gz"
      sha256 "fea3299bbd297103851f1b048acd0c25dcd091a8d6e2a5c8e99aaaf154674536"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mobile-club/reclaim-cli/releases/download/v0.37.0/reclaim-0.37.0-linux-arm64.tar.gz"
      sha256 "62e7590159b1e50366e734a49c45c7e7d8f4c5f53916d434569d8959ce542b65"
    end
    on_intel do
      url "https://github.com/mobile-club/reclaim-cli/releases/download/v0.37.0/reclaim-0.37.0-linux-x64.tar.gz"
      sha256 "00bd980a852ef3c2bc644fa47cdae1429732861bed6bb6a0f3c9fefa87447dfb"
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
