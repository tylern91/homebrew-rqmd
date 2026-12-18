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
  desc "Hybrid local document search in a single binary"
  homepage "https://github.com/tylern91/rqmd"
  license "MIT"

  on_macos do
    on_arm do
      # aarch64-apple-darwin (macOS, Apple Silicon)
      url "https://github.com/tylern91/rqmd/releases/download/v0.36.0/rqmd-v0.36.0-aarch64-apple-darwin.tar.gz"
      sha256 "57d7517c80fa79171d9e8a5b66a739c80fa788bc2c424d10dda73b5d1f6c09e3"
      version "0.36.0"
    end
  end

  on_linux do
    on_intel do
      # x86_64-unknown-linux-gnu (Linux, Intel/AMD 64-bit)
      url "https://github.com/tylern91/rqmd/releases/download/v0.36.0/rqmd-v0.36.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a7d6b32d062af3b2261092dbc67235acfc4309d1229839277ec7e4646542404d"
      version "0.36.0"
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
