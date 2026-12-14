# Non-publishing package-definition fixture; runtime/migration acceptance pending.
class CercanoCli < Formula
  desc "Cercano remote-capable command-line client"
  homepage "https://github.com/cercano-ai/Cercano"
  url "https://github.com/cercano-ai/Cercano/releases/download/v0.30.0/cercano-0.30.0-darwin-arm64.tar.gz"
  version "0.30.0"
  sha256 "d244d532953bf43cdb1c2e86b10814c8d940143398827cc44ba953983b71de22"
  license "Apache-2.0"

  depends_on macos: :monterey
  depends_on arch: :arm64

  def install
    bin.install "bin/cercano-cli"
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
    assert_match "cercano-cli v#{version}", shell_output("#{bin}/cercano-cli --version")
  end
end
