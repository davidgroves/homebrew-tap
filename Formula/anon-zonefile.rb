class AnonZonefile < Formula
  desc "Strip DNSSEC and deterministically anonymise BIND-style zonefiles"
  homepage "https://github.com/davidgroves/anon-zonefile"
  url "https://github.com/davidgroves/anon-zonefile/releases/download/v0.1.1/anon-zonefile-macos-aarch64.tar.gz"
  sha256 "b4cc72980018a3fe6d71505dad52c36799c371792ace24b5b0f4423443c75958"
  license any_of: ["MIT", "Apache-2.0"]

  depends_on arch: :arm64

  def install
    bin.install "anon-zonefile"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/anon-zonefile --version")
  end
end
