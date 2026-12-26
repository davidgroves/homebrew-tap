class DwgDnssecSigner < Formula
  desc "DNSSEC zone signer for very large zones"
  homepage "https://github.com/davidgroves/dwg-dnssec-signer"
  url "https://github.com/davidgroves/dwg-dnssec-signer/releases/download/v0.10.0/dwg-dnssec-signer-macos-aarch64.tar.gz"
  sha256 "b75b9ddafaa1e4712f2f920693dd4a16b226bb9c71a37c0132be7f1a8cb31373"
  license any_of: ["MIT", "Apache-2.0"]

  depends_on arch: :arm64

  def install
    bin.install "dwg-dnssec-signer"
    bin.install "dwg-dnssec-signer-inline"
    bin.install "dwg-dnssec-parent-agent"
  end

  test do
    assert_match "0.10.0", shell_output("#{bin}/dwg-dnssec-signer --version")
  end
end
