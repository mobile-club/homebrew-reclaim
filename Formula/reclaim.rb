# The Homebrew formula of the reclaim CLI. The release workflow of the
# Foundation writes this file from the SHA256SUMS of the release. Do not
# change it by hand: the next release replaces it.
class Reclaim < Formula
  desc "Command-line interface of reclaim"
  homepage "https://github.com/mobile-club/reclaim-cli"
  version "0.38.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/mobile-club/reclaim-cli/releases/download/v0.38.0/reclaim-0.38.0-darwin-arm64.tar.gz"
      sha256 "a4933d777b25bf4cea74d69029523df76e725daba23e92def3005f6e401d5b91"
    end
    on_intel do
      url "https://github.com/mobile-club/reclaim-cli/releases/download/v0.38.0/reclaim-0.38.0-darwin-x64.tar.gz"
      sha256 "d98cb999234c002264c9b1032f20af16bee02deec095cc3aaf5588562ac1ae3d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mobile-club/reclaim-cli/releases/download/v0.38.0/reclaim-0.38.0-linux-arm64.tar.gz"
      sha256 "1b81864cb31e45b361422648f8af6699259332117ca8631530f03f3e2b93da16"
    end
    on_intel do
      url "https://github.com/mobile-club/reclaim-cli/releases/download/v0.38.0/reclaim-0.38.0-linux-x64.tar.gz"
      sha256 "3ca2b6a321eae35b13c107191fe0d0a5a6c6503743f0567c15ad85be6a8f2514"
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
