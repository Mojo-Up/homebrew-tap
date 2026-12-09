class MojoupNode < Formula
  desc "Headless AI Workbench node: runs agent teams on a machine without a screen"
  homepage "https://github.com/Mojo-Up/ai-workbench-releases"
  version "0.92.65"
  # Free to use, not open source (LICENSE in the releases repository); no SPDX identifier says that.
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Mojo-Up/ai-workbench-releases/releases/download/v0.92.65/MojoUp-AI-Workbench-Node-0.92.65-darwin-arm64.tar.gz"
      sha256 "e115e3a89083b436d3a4ce4b305e97ecea806a2031722372983248a550450be4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Mojo-Up/ai-workbench-releases/releases/download/v0.92.65/MojoUp-AI-Workbench-Node-0.92.65-linux-arm64.tar.gz"
      sha256 "359102fd9890e733213fc547952a2cee5fb1c5d866fcb64288650e3f2eff950a"
    end
    on_intel do
      url "https://github.com/Mojo-Up/ai-workbench-releases/releases/download/v0.92.65/MojoUp-AI-Workbench-Node-0.92.65-linux-x64.tar.gz"
      sha256 "ac0565ebb0d5aebd318af01304c4b000da49a8118453208eee2088180bd3bc99"
    end
  end

  def install
    libexec.install Dir["*"]
    bin.write_exec_script libexec/"mojoup-node"
  end

  def caveats
    <<~EOS
      Update with `brew upgrade mojoup-node` rather than `mojoup-node update`: Homebrew owns this copy.
      Run `mojoup-node` once for the guided set-up (pairing, joining an organisation, running as a service).
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mojoup-node --version")
  end
end
