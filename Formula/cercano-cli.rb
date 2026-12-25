class CercanoCli < Formula
  desc "Cercano remote-capable command-line client"
  homepage "https://github.com/cercano-ai/Cercano"
  url "https://github.com/cercano-ai/Cercano/releases/download/v0.31.0/cercano-0.31.0-darwin-arm64.tar.gz"
  version "0.31.0"
  sha256 "ac8c1142377988ddfc234d6ca96c40eb35a00c6c86e4a7457c9199db1db6221b"
  license "Apache-2.0"

  depends_on macos: :monterey
  depends_on arch: :arm64

  def install
    bin.install "bin/cercano-cli"
  end

  def caveats
    <<~EOS
      Installs the terminal client as `cercano-cli`.
      No model runtime is bundled. Setup and upgrade notes:
        https://github.com/cercano-ai/Cercano/blob/main/docs/installation-macos.md
      Installing or upgrading does not start, stop, or restart a running agent.
    EOS
  end

  test do
    assert_match "cercano-cli v#{version}", shell_output("#{bin}/cercano-cli --version")
  end
end
