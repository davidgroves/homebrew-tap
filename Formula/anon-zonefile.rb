class AnonZonefile < Formula
  desc "Strip DNSSEC and deterministically anonymise BIND-style zonefiles"
  homepage "https://github.com/davidgroves/anon-zonefile"
  url "https://github.com/davidgroves/anon-zonefile/releases/download/v0.1.0/anon-zonefile-macos-aarch64.tar.gz"
  sha256 "f67429e61bdcde6db9af0425d2a61d29d90ca88c93f6e4a4f8454faeb9de0963"
  license any_of: ["MIT", "Apache-2.0"]
  version "0.1.0"

  depends_on arch: :arm64

  def install
    bin.install "anon-zonefile"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/anon-zonefile --version")
  end
end
