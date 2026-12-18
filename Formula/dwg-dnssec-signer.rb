class DwgDnssecSigner < Formula
  desc "DNSSEC zone signer for very large zones"
  homepage "https://github.com/davidgroves/dwg-dnssec-signer"
  url "https://github.com/davidgroves/dwg-dnssec-signer/releases/download/v0.6.1/dwg-dnssec-signer-macos-aarch64.tar.gz"
  sha256 "6a0036012aca59f8855970b3e458c9000c9f4aa84ea62e51692a967bde92a8d7"
  license any_of: ["MIT", "Apache-2.0"]

  depends_on arch: :arm64

  def install
    bin.install "dwg-dnssec-signer"
    bin.install "dwg-dnssec-signer-inline"
    bin.install "dwg-dnssec-parent-agent"
  end

  test do
    assert_match "0.6.1", shell_output("#{bin}/dwg-dnssec-signer --version")
  end
end
