# The Homebrew formula of the reclaim CLI. The release workflow of the
# Foundation writes this file from the SHA256SUMS of the release. Do not
# change it by hand: the next release replaces it.
class Reclaim < Formula
  desc "Command-line interface of reclaim"
  homepage "https://github.com/mobile-club/reclaim-cli"
  version "0.54.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/mobile-club/reclaim-cli/releases/download/v0.54.0/reclaim-0.54.0-darwin-arm64.tar.gz"
      sha256 "c6cb32d91060b57dd89ff8bf44c49c0a03bdb8c89665dd3cfba536d40f5ef946"
    end
    on_intel do
      url "https://github.com/mobile-club/reclaim-cli/releases/download/v0.54.0/reclaim-0.54.0-darwin-x64.tar.gz"
      sha256 "55a43357cc28f5ff257b8322f89066cae8ed108a09687facb5091c46278dff13"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mobile-club/reclaim-cli/releases/download/v0.54.0/reclaim-0.54.0-linux-arm64.tar.gz"
      sha256 "477183111f6a76e7ddb3a33e03959626f1ef03b67184249cb8f78453c53b6367"
    end
    on_intel do
      url "https://github.com/mobile-club/reclaim-cli/releases/download/v0.54.0/reclaim-0.54.0-linux-x64.tar.gz"
      sha256 "7054c7de9447af15011ce5039788fa64ab6ff0c661163c8363f775241a30f585"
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
