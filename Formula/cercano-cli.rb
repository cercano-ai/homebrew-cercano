# Non-publishing package-definition fixture; runtime/migration acceptance pending.
class CercanoCli < Formula
  desc "Cercano remote-capable command-line client"
  homepage "https://github.com/cercano-ai/Cercano"
  url "https://github.com/cercano-ai/Cercano/releases/download/v0.29.1/cercano-0.29.1-darwin-arm64.tar.gz"
  version "0.29.1"
  sha256 "51048b1a2f63d1cc9b9c61a0f1c004d3050b09ce9afb9d13fc08a89cafaaf98e"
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
