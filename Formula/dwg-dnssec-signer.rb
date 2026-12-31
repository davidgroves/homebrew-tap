class DwgDnssecSigner < Formula
  desc "DNSSEC zone signer for very large zones"
  homepage "https://github.com/davidgroves/dwg-dnssec-signer"
  url "https://github.com/davidgroves/dwg-dnssec-signer/releases/download/v0.14.0/dwg-dnssec-signer-macos-aarch64.tar.gz"
  sha256 "5b4f643c1e94baae64eb29e11e01083532e4e61953fe2b9b22227c6298680c43"
  license any_of: ["MIT", "Apache-2.0"]

  depends_on arch: :arm64

  def install
    bin.install "dwg-dnssec-signer"
    bin.install "dwg-dnssec-signer-inline"
    bin.install "dwg-dnssec-parent-agent"
  end

  test do
    assert_match "0.14.0", shell_output("#{bin}/dwg-dnssec-signer --version")
  end
end
