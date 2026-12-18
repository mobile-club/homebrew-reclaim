# The Homebrew formula of the reclaim CLI. The release workflow of the
# Foundation writes this file from the SHA256SUMS of the release. Do not
# change it by hand: the next release replaces it.
class Reclaim < Formula
  desc "Command-line interface of reclaim"
  homepage "https://github.com/mobile-club/reclaim-cli"
  version "0.51.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/mobile-club/reclaim-cli/releases/download/v0.51.0/reclaim-0.51.0-darwin-arm64.tar.gz"
      sha256 "8a3c18259692bb04ad8740d8fc60ea26b11084026b87319e5c511f0d2eb3f6c3"
    end
    on_intel do
      url "https://github.com/mobile-club/reclaim-cli/releases/download/v0.51.0/reclaim-0.51.0-darwin-x64.tar.gz"
      sha256 "5df4a32f105f8b683389104fec3e1c460fd688f6fb99c011363d939d322870e3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mobile-club/reclaim-cli/releases/download/v0.51.0/reclaim-0.51.0-linux-arm64.tar.gz"
      sha256 "920988c108a35131de41abe22b3ef78d5b43f61462ad91caade5e96ec65212e9"
    end
    on_intel do
      url "https://github.com/mobile-club/reclaim-cli/releases/download/v0.51.0/reclaim-0.51.0-linux-x64.tar.gz"
      sha256 "62bc7cdf47092ea6eef8e9d2d373cc751e7a7ce35034177cd1c1a333648db960"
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
