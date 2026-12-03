class MojoupNode < Formula
  desc "Headless AI Workbench node: runs agent teams on a machine without a screen"
  homepage "https://github.com/Mojo-Up/ai-workbench-releases"
  version "0.92.59"
  # Free to use, not open source (LICENSE in the releases repository); no SPDX identifier says that.
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Mojo-Up/ai-workbench-releases/releases/download/v0.92.59/MojoUp-AI-Workbench-Node-0.92.59-darwin-arm64.tar.gz"
      sha256 "65e60ce6663a6fa841e72f3239f7f07d7128a3a4087c73016148742b8b4b2c96"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Mojo-Up/ai-workbench-releases/releases/download/v0.92.59/MojoUp-AI-Workbench-Node-0.92.59-linux-arm64.tar.gz"
      sha256 "29e0870d1620d07a40b6bab588a3adda77ddb5771de468b6dbdb269278321326"
    end
    on_intel do
      url "https://github.com/Mojo-Up/ai-workbench-releases/releases/download/v0.92.59/MojoUp-AI-Workbench-Node-0.92.59-linux-x64.tar.gz"
      sha256 "5666290727946570b59351c657e049e9473ef867515a40f7577d5ac823ed7212"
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
