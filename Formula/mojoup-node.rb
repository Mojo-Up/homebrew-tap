class MojoupNode < Formula
  desc "Headless AI Workbench node: runs agent teams on a machine without a screen"
  homepage "https://github.com/Mojo-Up/ai-workbench-releases"
  version "0.92.62"
  # Free to use, not open source (LICENSE in the releases repository); no SPDX identifier says that.
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Mojo-Up/ai-workbench-releases/releases/download/v0.92.62/MojoUp-AI-Workbench-Node-0.92.62-darwin-arm64.tar.gz"
      sha256 "0ffd4eb9ee8339f8f32f84b5fd5a06b8579c62ccc79fbd7662d351c2f5b47132"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Mojo-Up/ai-workbench-releases/releases/download/v0.92.62/MojoUp-AI-Workbench-Node-0.92.62-linux-arm64.tar.gz"
      sha256 "2605f5703f875b268fc87b06e1b5b7a861f7f5a8ee709473418560e9e9974039"
    end
    on_intel do
      url "https://github.com/Mojo-Up/ai-workbench-releases/releases/download/v0.92.62/MojoUp-AI-Workbench-Node-0.92.62-linux-x64.tar.gz"
      sha256 "e067916204b5629497d382db7bc2fbb2baa5436e7e47f8d92fc4d54233d0feef"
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
