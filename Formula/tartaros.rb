class Tartaros < Formula
  desc "Sandbox for coding agents: Seatbelt on macOS, Landlock and seccomp on Linux"
  homepage "https://github.com/carlostapiacl/tartaros"
  version "0.1.0-alpha.27"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/carlostapiacl/tartaros/releases/download/v0.1.0-alpha.27/tartaros-darwin-arm64"
      sha256 "0e717fd6c972af0ade5992dfafe3778e87fea6e9a5e58ae5dd7b345e99cd7399"
    end
    on_intel do
      url "https://github.com/carlostapiacl/tartaros/releases/download/v0.1.0-alpha.27/tartaros-darwin-x64"
      sha256 "d24edb41ed8d8b7347bfb848dffefecb1e2f51ed5cb51b9ef73dfbfb92f165bd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/carlostapiacl/tartaros/releases/download/v0.1.0-alpha.27/tartaros-linux-arm64"
      sha256 "68be00116e8220db6238654744c979bcefde7f119b956da8c31a953a2c28913b"
    end
    on_intel do
      url "https://github.com/carlostapiacl/tartaros/releases/download/v0.1.0-alpha.27/tartaros-linux-x64"
      sha256 "f6a7904163961eccd7b64b908172c74b7811b5393053351619a7564ee1620ee9"
    end
  end

  def install
    bin.install Dir["tartaros-*"].first => "tartaros"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tartaros version")
  end
end
