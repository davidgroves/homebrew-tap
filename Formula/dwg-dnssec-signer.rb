class DwgDnssecSigner < Formula
  desc "DNSSEC zone signer for very large zones"
  homepage "https://github.com/davidgroves/dwg-dnssec-signer"
  url "https://github.com/davidgroves/dwg-dnssec-signer/releases/download/v0.13.0/dwg-dnssec-signer-macos-aarch64.tar.gz"
  sha256 "c86e4ba6ecf8eae7637bab936a88511fa44bbad7c9d08602dfcad312ecae5d82"
  license any_of: ["MIT", "Apache-2.0"]

  depends_on arch: :arm64

  def install
    bin.install "dwg-dnssec-signer"
    bin.install "dwg-dnssec-signer-inline"
    bin.install "dwg-dnssec-parent-agent"
  end

  test do
    assert_match "0.13.0", shell_output("#{bin}/dwg-dnssec-signer --version")
  end
end
