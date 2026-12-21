class Qubrics < Formula
  desc "Command-line access to Qubrics APIs"
  homepage "https://qubrics.com/docs"
  url "https://registry.npmjs.org/@qubrics/cli/-/cli-2.4.0.tgz"
  sha256 "fb7d9a376f09bcf21c8c7f82c6e2beb90df3d84069bf912e00d1f0ab9a02d84b"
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
