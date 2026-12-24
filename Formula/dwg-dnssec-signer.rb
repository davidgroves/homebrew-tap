class DwgDnssecSigner < Formula
  desc "DNSSEC zone signer for very large zones"
  homepage "https://github.com/davidgroves/dwg-dnssec-signer"
  url "https://github.com/davidgroves/dwg-dnssec-signer/releases/download/v0.9.0/dwg-dnssec-signer-macos-aarch64.tar.gz"
  sha256 "ffa0ffce6938969df547d4fd2f2d0b3c94cba3509ee8a160271edc5a2bc75490"
  license any_of: ["MIT", "Apache-2.0"]

  depends_on arch: :arm64

  def install
    bin.install "dwg-dnssec-signer"
    bin.install "dwg-dnssec-signer-inline"
    bin.install "dwg-dnssec-parent-agent"
  end

  test do
    assert_match "0.9.0", shell_output("#{bin}/dwg-dnssec-signer --version")
  end
end
