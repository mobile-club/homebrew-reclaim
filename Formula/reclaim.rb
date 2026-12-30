# The Homebrew formula of the reclaim CLI. The release workflow of the
# Foundation writes this file from the SHA256SUMS of the release. Do not
# change it by hand: the next release replaces it.
class Reclaim < Formula
  desc "Command-line interface of reclaim"
  homepage "https://github.com/mobile-club/reclaim-cli"
  version "0.60.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/mobile-club/reclaim-cli/releases/download/v0.60.0/reclaim-0.60.0-darwin-arm64.tar.gz"
      sha256 "570327e4be055759222e355ce998957b9f7ddf96b53ab257d28a5ec4f88e1d0d"
    end
    on_intel do
      url "https://github.com/mobile-club/reclaim-cli/releases/download/v0.60.0/reclaim-0.60.0-darwin-x64.tar.gz"
      sha256 "d7432af723122783a6ea44c2f7917b7cb25131d3c584f9052288281904381d7b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mobile-club/reclaim-cli/releases/download/v0.60.0/reclaim-0.60.0-linux-arm64.tar.gz"
      sha256 "743da56389a5a9942dcd5851ca708baaabbb8585767d6a00c3243621d6972b03"
    end
    on_intel do
      url "https://github.com/mobile-club/reclaim-cli/releases/download/v0.60.0/reclaim-0.60.0-linux-x64.tar.gz"
      sha256 "aad0f0bf8acf80872ed1f662bc8f60f7445ecde8c87430b8aa75836fcc0ca1bc"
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
