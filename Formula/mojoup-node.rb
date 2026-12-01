class MojoupNode < Formula
  desc "Headless AI Workbench node: runs agent teams on a machine without a screen"
  homepage "https://github.com/Mojo-Up/ai-workbench-releases"
  version "0.92.54"
  # Free to use, not open source (LICENSE in the releases repository); no SPDX identifier says that.
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Mojo-Up/ai-workbench-releases/releases/download/v0.92.54/MojoUp-AI-Workbench-Node-0.92.54-darwin-arm64.tar.gz"
      sha256 "4890fb759111c3547b0c790d2e7e375191b539d4bf1638f3936676171874fdf6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Mojo-Up/ai-workbench-releases/releases/download/v0.92.54/MojoUp-AI-Workbench-Node-0.92.54-linux-arm64.tar.gz"
      sha256 "180bd99babefe0e7bcbee2d719a14ea26854d2404cd9a7e66342c331124c4493"
    end
    on_intel do
      url "https://github.com/Mojo-Up/ai-workbench-releases/releases/download/v0.92.54/MojoUp-AI-Workbench-Node-0.92.54-linux-x64.tar.gz"
      sha256 "0e7a2b123adf256f9432035d838abfbd2471328c15e9bbb5569dc0bdd22b05cf"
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
