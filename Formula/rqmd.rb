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
      url "https://github.com/tylern91/rqmd/releases/download/v0.35.0/rqmd-v0.35.0-aarch64-apple-darwin.tar.gz"
      sha256 "b30ebb9cdf8e8b5b76ac7b1591015c76ca6900863d5852f207957b68cdc52860"
      version "0.35.0"
    end
  end

  on_linux do
    on_intel do
      # x86_64-unknown-linux-gnu (Linux, Intel/AMD 64-bit)
      url "https://github.com/tylern91/rqmd/releases/download/v0.35.0/rqmd-v0.35.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "985d5514faa7183da015ca747ff305a27070639b47d6741ec90e6f6a995ca391"
      version "0.35.0"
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
