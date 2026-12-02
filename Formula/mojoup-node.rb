class MojoupNode < Formula
  desc "Headless AI Workbench node: runs agent teams on a machine without a screen"
  homepage "https://github.com/Mojo-Up/ai-workbench-releases"
  version "0.92.58"
  # Free to use, not open source (LICENSE in the releases repository); no SPDX identifier says that.
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Mojo-Up/ai-workbench-releases/releases/download/v0.92.58/MojoUp-AI-Workbench-Node-0.92.58-darwin-arm64.tar.gz"
      sha256 "5584364049eb601a74b7bffd95f456aa96deea1abcdd8fba578995bec206a5ee"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Mojo-Up/ai-workbench-releases/releases/download/v0.92.58/MojoUp-AI-Workbench-Node-0.92.58-linux-arm64.tar.gz"
      sha256 "ebbbf82db86e619d99780f485fddb078289792dc2901d58489e956445cc49133"
    end
    on_intel do
      url "https://github.com/Mojo-Up/ai-workbench-releases/releases/download/v0.92.58/MojoUp-AI-Workbench-Node-0.92.58-linux-x64.tar.gz"
      sha256 "daeec995696726903a0defd8ed4cc9d1a074bdacec38eb8ec3a5b4297eb7e909"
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
