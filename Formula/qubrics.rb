class Qubrics < Formula
  desc "Command-line access to Qubrics APIs"
  homepage "https://qubrics.com/docs"
  url "https://registry.npmjs.org/@qubrics/cli/-/cli-2.2.0.tgz"
  sha256 "192da8fdccf112211f17bf8adfcd52b1a1b7b10043915c9aecf7f77cae5aa70d"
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
