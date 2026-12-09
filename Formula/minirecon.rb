class Minirecon < Formula
  desc "Authorized recon console: port scan, web probing, SQLi verification, local lab"
  homepage "https://github.com/Calvin1-tech/minirecon"
  url "https://github.com/Calvin1-tech/minirecon/archive/refs/tags/v1.2.0.tar.gz"
  sha256 "aff2c1dc6270a23b97d9fb0014e596781e6d5fe0385be0d5a73d28e98041e65d"
  license "GPL-3.0-only"

  depends_on "python@3.12"

  def install
    libexec.install Dir["*"]
    (bin/"minirecon").write <<~SH
      #!/bin/bash
      exec "#{formula_opt_bin("python@3.12")}/python3" "#{libexec}/minirecon.py" "$@"
    SH
    chmod 0755, bin/"minirecon"
  end

  test do
    assert_match "MiniRecon", shell_output("#{bin}/minirecon --version")
    assert_match "dirb", shell_output("#{bin}/minirecon dirb --help")
  end
end
