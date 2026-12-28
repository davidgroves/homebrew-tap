class DwgDnssecSigner < Formula
  desc "DNSSEC zone signer for very large zones"
  homepage "https://github.com/davidgroves/dwg-dnssec-signer"
  url "https://github.com/davidgroves/dwg-dnssec-signer/releases/download/v0.11.0/dwg-dnssec-signer-macos-aarch64.tar.gz"
  sha256 "81883beb5956b26bb2c04dd975e6e70492410940eb706902700093a30f23b126"
  license any_of: ["MIT", "Apache-2.0"]

  depends_on arch: :arm64

  def install
    bin.install "dwg-dnssec-signer"
    bin.install "dwg-dnssec-signer-inline"
    bin.install "dwg-dnssec-parent-agent"
  end

  test do
    assert_match "0.11.0", shell_output("#{bin}/dwg-dnssec-signer --version")
  end
end
