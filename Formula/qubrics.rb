class Qubrics < Formula
  desc "Command-line access to Qubrics APIs"
  homepage "https://qubrics.com/docs"
  url "https://registry.npmjs.org/@qubrics/cli/-/cli-2.3.1.tgz"
  sha256 "ff60399e12c4d376ae55dae1dfa8019812b56113a633815759d2d13874055980"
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
