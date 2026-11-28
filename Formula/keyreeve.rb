class Keyreeve < Formula
  desc "Key checks, provider recipes and the stand-in proxy of keyreeve, for Linux"
  homepage "https://github.com/carlostapiacl/keyreeve"
  version "0.1.0-alpha.2"
  license "MIT"

  # On a Mac, the app carries the vault and this same command: brew install --cask carlostapiacl/tap/keyreeve
  depends_on :linux

  on_linux do
    on_arm do
      url "https://github.com/carlostapiacl/keyreeve/releases/download/v0.1.0-alpha.2/keyreeve-linux-arm64"
      sha256 "03e3fa469f04c30cc79f3794b186562277d64b6465b7f5fa79e35fb76e4cdca5"
    end
    on_intel do
      url "https://github.com/carlostapiacl/keyreeve/releases/download/v0.1.0-alpha.2/keyreeve-linux-x64"
      sha256 "6e501fe42c5cebffe14f64340f39d80e2ffc1ef955f6e871522b30aa68a6a7af"
    end
  end

  def install
    bin.install Dir["keyreeve-*"].first => "keyreeve"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/keyreeve --version")
  end
end
