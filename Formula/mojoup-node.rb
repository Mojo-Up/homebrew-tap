class MojoupNode < Formula
  desc "Headless AI Workbench node: runs agent teams on a machine without a screen"
  homepage "https://github.com/Mojo-Up/ai-workbench-releases"
  version "0.92.63"
  # Free to use, not open source (LICENSE in the releases repository); no SPDX identifier says that.
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Mojo-Up/ai-workbench-releases/releases/download/v0.92.63/MojoUp-AI-Workbench-Node-0.92.63-darwin-arm64.tar.gz"
      sha256 "05e82508575a0285c71f1605c6d1e282383b4167fa65990babfbc30900f9483c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Mojo-Up/ai-workbench-releases/releases/download/v0.92.63/MojoUp-AI-Workbench-Node-0.92.63-linux-arm64.tar.gz"
      sha256 "6abd20e67b618df4c5dce9dcd0ff5b2dd52159703063d71120be85904b6357ad"
    end
    on_intel do
      url "https://github.com/Mojo-Up/ai-workbench-releases/releases/download/v0.92.63/MojoUp-AI-Workbench-Node-0.92.63-linux-x64.tar.gz"
      sha256 "25570c31d96cfd7a92cb8cb8be08b912e0e8d976efa9e55369891feefa1b672d"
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
