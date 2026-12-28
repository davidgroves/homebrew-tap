class DwgDnssecSigner < Formula
  desc "DNSSEC zone signer for very large zones"
  homepage "https://github.com/davidgroves/dwg-dnssec-signer"
  url "https://github.com/davidgroves/dwg-dnssec-signer/releases/download/v0.12.0/dwg-dnssec-signer-macos-aarch64.tar.gz"
  sha256 "3cb53014a83a6c108b5cf74bd86420f5f47147a4c340eb76bf39a2875d86fbf0"
  license any_of: ["MIT", "Apache-2.0"]

  depends_on arch: :arm64

  def install
    bin.install "dwg-dnssec-signer"
    bin.install "dwg-dnssec-signer-inline"
    bin.install "dwg-dnssec-parent-agent"
  end

  test do
    assert_match "0.12.0", shell_output("#{bin}/dwg-dnssec-signer --version")
  end
end
