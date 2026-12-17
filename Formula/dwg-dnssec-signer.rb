class DwgDnssecSigner < Formula
  desc "DNSSEC zone signer for very large zones"
  homepage "https://github.com/davidgroves/dwg-dnssec-signer"
  url "https://github.com/davidgroves/dwg-dnssec-signer/releases/download/v0.6.0/dwg-dnssec-signer-macos-aarch64.tar.gz"
  sha256 "0e3b6dc852dc46c1c2d82438c1587d7439d0868e304ddcfb8d7764f90fde2d59"
  license "MIT OR Apache-2.0"
  version "0.6.0"

  depends_on arch: :arm64

  def install
    bin.install "dwg-dnssec-signer"
    bin.install "dwg-dnssec-signer-inline"
    bin.install "dwg-dnssec-parent-agent"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dwg-dnssec-signer --version")
  end
end
