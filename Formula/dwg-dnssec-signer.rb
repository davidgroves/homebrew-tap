class DwgDnssecSigner < Formula
  desc "DNSSEC zone signer for very large zones"
  homepage "https://github.com/davidgroves/dwg-dnssec-signer"
  url "https://github.com/davidgroves/dwg-dnssec-signer/releases/download/v0.6.2/dwg-dnssec-signer-macos-aarch64.tar.gz"
  sha256 "8365adcdb545f766dfd6bd26a0ca2f4d5431489b553fecf6e2e209beb6ed809a"
  license any_of: ["MIT", "Apache-2.0"]

  depends_on arch: :arm64

  def install
    bin.install "dwg-dnssec-signer"
    bin.install "dwg-dnssec-signer-inline"
    bin.install "dwg-dnssec-parent-agent"
  end

  test do
    assert_match "0.6.2", shell_output("#{bin}/dwg-dnssec-signer --version")
  end
end
