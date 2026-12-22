class Qubrics < Formula
  desc "Command-line access to Qubrics APIs"
  homepage "https://qubrics.com/docs"
  url "https://registry.npmjs.org/@qubrics/cli/-/cli-2.5.0.tgz"
  sha256 "138259d7aa0536c93ae3ed6ab7e7979336a5ebdc61dbe203d55bf57855210030"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/qubrics --version")
    assert_match "qubrics", shell_output("#{bin}/qubrics --help")
  end
end
