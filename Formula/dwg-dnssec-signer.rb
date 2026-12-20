class DwgDnssecSigner < Formula
  desc "DNSSEC zone signer for very large zones"
  homepage "https://github.com/davidgroves/dwg-dnssec-signer"
  url "https://github.com/davidgroves/dwg-dnssec-signer/releases/download/v0.7.0/dwg-dnssec-signer-macos-aarch64.tar.gz"
  sha256 "508d00523bd91e972aeadea5863da396af7086920417b1555dab86d73d31bead"
  license any_of: ["MIT", "Apache-2.0"]

  depends_on arch: :arm64

  def install
    bin.install "dwg-dnssec-signer"
    bin.install "dwg-dnssec-signer-inline"
    bin.install "dwg-dnssec-parent-agent"
  end

  test do
    assert_match "0.7.0", shell_output("#{bin}/dwg-dnssec-signer --version")
  end
end
