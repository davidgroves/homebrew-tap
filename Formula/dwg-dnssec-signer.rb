class DwgDnssecSigner < Formula
  desc "DNSSEC zone signer for very large zones"
  homepage "https://github.com/davidgroves/dwg-dnssec-signer"
  url "https://github.com/davidgroves/dwg-dnssec-signer/releases/download/v0.8.0/dwg-dnssec-signer-macos-aarch64.tar.gz"
  sha256 "2862baf22fd7e862130ba0e48c1b78d66084c04fe99c8db5b178201724eb020f"
  license any_of: ["MIT", "Apache-2.0"]

  depends_on arch: :arm64

  def install
    bin.install "dwg-dnssec-signer"
    bin.install "dwg-dnssec-signer-inline"
    bin.install "dwg-dnssec-parent-agent"
  end

  test do
    assert_match "0.8.0", shell_output("#{bin}/dwg-dnssec-signer --version")
  end
end
