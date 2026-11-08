# Homebrew formula template for rqmd.
#
# This file lives in the rqmd source repo at packaging/homebrew/rqmd.rb.template.
# scripts/update-homebrew-formula.sh renders it (substituting the RQMD_*
# placeholders below) into packaging/homebrew/rqmd.rb, then pushes that
# rendered copy to the Homebrew tap (github.com/tylern91/homebrew-rqmd) on
# each release. Never edit packaging/homebrew/rqmd.rb directly — it's a
# generated file, not the template.
#
# Install:
#   brew tap tylern91/rqmd
#   brew install rqmd
class Rqmd < Formula
  desc "Hybrid local document search in a single static binary"
  homepage "https://github.com/tylern91/rqmd"
  license "MIT"

  on_macos do
    on_arm do
      # aarch64-apple-darwin (macOS, Apple Silicon)
      url "https://github.com/tylern91/rqmd/releases/download/v0.34.0/rqmd-v0.34.0-aarch64-apple-darwin.tar.gz"
      sha256 "cbd868cdf2a59e3573e337b773e68a175af65d20f360bfc966e336e086ead582"
      version "0.34.0"
    end
  end

  on_linux do
    on_intel do
      # x86_64-unknown-linux-gnu (Linux, Intel/AMD 64-bit)
      url "https://github.com/tylern91/rqmd/releases/download/v0.34.0/rqmd-v0.34.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7f13bb40d3ffbdeb1d2b7c64ccf28f95b4fc2a9b99a71fe79ffadd0f7ad44aca"
      version "0.34.0"
    end
  end

  def install
    bin.install "rqmd"
    doc.install "LICENSE", "THIRD-PARTY-LICENSES.md"
  end

  test do
    system "#{bin}/rqmd", "--version"
  end
end
