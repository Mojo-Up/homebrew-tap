class MojoupNode < Formula
  desc "Headless AI Workbench node: runs agent teams on a machine without a screen"
  homepage "https://github.com/Mojo-Up/ai-workbench-releases"
  version "0.92.57"
  # Free to use, not open source (LICENSE in the releases repository); no SPDX identifier says that.
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Mojo-Up/ai-workbench-releases/releases/download/v0.92.57/MojoUp-AI-Workbench-Node-0.92.57-darwin-arm64.tar.gz"
      sha256 "c51adedc67bff302253cf738d08c1c7709ceab6c250f66ab05513b3f26d66ce1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Mojo-Up/ai-workbench-releases/releases/download/v0.92.57/MojoUp-AI-Workbench-Node-0.92.57-linux-arm64.tar.gz"
      sha256 "b73605b8694665778f3a5ce2954d901058357bb8b2668586e1183b6b5c2d00cb"
    end
    on_intel do
      url "https://github.com/Mojo-Up/ai-workbench-releases/releases/download/v0.92.57/MojoUp-AI-Workbench-Node-0.92.57-linux-x64.tar.gz"
      sha256 "4a53d7eae78811572f5b687a4c00d171659acf13a001d78bb3ae285240bdd8f4"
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
