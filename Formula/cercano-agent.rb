class CercanoAgent < Formula
  desc "Agent that runs models and tools for Cercano clients"
  homepage "https://github.com/cercano-ai/Cercano"
  url "https://github.com/cercano-ai/Cercano/releases/download/v0.31.0/cercano-0.31.0-darwin-arm64.tar.gz"
  version "0.31.0"
  sha256 "ac8c1142377988ddfc234d6ca96c40eb35a00c6c86e4a7457c9199db1db6221b"
  license "Apache-2.0"

  depends_on macos: :monterey
  depends_on arch: :arm64
  # The agent's Grep capability resolves ripgrep beside the server binary and
  # then from PATH; the archive vendors rg, but PATH coverage is required too.
  depends_on "ripgrep"

  def install
    bin.install "bin/cercano"
  end

  def caveats
    <<~EOS
      Installs the agent as `cercano`.
      No model runtime is bundled. Setup and upgrade notes:
        https://github.com/cercano-ai/Cercano/blob/main/docs/installation-macos.md
      Installing or upgrading does not start, stop, or restart a running agent.
    EOS
  end

  test do
    assert_match "cercano v#{version}", shell_output("#{bin}/cercano --version")
  end
end
