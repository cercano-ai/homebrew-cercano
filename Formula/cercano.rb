class Cercano < Formula
  desc "Cercano CLI and agent convenience dependencies"
  homepage "https://github.com/cercano-ai/Cercano"
  url "https://github.com/cercano-ai/Cercano/releases/download/v0.32.0/cercano-0.32.0-darwin-arm64.tar.gz"
  version "0.32.0"
  sha256 "f507187f5b4da31bb41a683c126a88c7dc3b14a15b61502887d9583f865e7123"
  license "Apache-2.0"

  depends_on macos: :monterey
  depends_on arch: :arm64

  # Coordinated release set, not an atomic upgrade or an exact-version lock.
  depends_on "cercano-agent"
  depends_on "cercano-cli"

  def install
    # Keep the keg nonempty without owning commands or runtime resources.
    pkgshare.install "README.txt"
  end

  def caveats
    <<~EOS
      Installs cercano-agent (`cercano`) and cercano-cli (`cercano-cli`).
      No model runtime is bundled. Setup and upgrade notes:
        https://github.com/cercano-ai/Cercano/blob/main/docs/installation-macos.md
      Installing or upgrading does not start, stop, or restart a running agent.
    EOS
  end

  test do
    assert_predicate Formula["cercano-agent"].opt_bin/"cercano", :executable?
    assert_predicate Formula["cercano-cli"].opt_bin/"cercano-cli", :executable?
  end
end
