# Non-publishing package-definition fixture; runtime/migration acceptance pending.
class CercanoAgent < Formula
  desc "Cercano agent (incomplete runtime fixture)"
  homepage "https://github.com/cercano-ai/Cercano"
  url "https://github.com/cercano-ai/Cercano/releases/download/v0.31.0/cercano-0.31.0-darwin-arm64.tar.gz"
  version "0.31.0"
  sha256 "ac8c1142377988ddfc234d6ca96c40eb35a00c6c86e4a7457c9199db1db6221b"
  license "Apache-2.0"

  depends_on macos: :monterey
  depends_on arch: :arm64

  def install
    bin.install "bin/cercano"
  end

  def caveats
    <<~EOS
      Package-definition fixture only; not release-ready.
      No bundled llama/model runtime; full runtime acceptance remains blocked.
      Installation does not start, stop, or restart an agent.
      Old-monolith migration requires isolated native acceptance before publication.
    EOS
  end

  test do
    assert_match "cercano v#{version}", shell_output("#{bin}/cercano --version")
  end
end
