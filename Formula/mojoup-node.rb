class MojoupNode < Formula
  desc "Headless AI Workbench node: runs agent teams on a machine without a screen"
  homepage "https://github.com/Mojo-Up/ai-workbench-releases"
  version "0.92.53"
  # Free to use, not open source (LICENSE in the releases repository); no SPDX identifier says that.
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Mojo-Up/ai-workbench-releases/releases/download/v0.92.53/MojoUp-AI-Workbench-Node-0.92.53-darwin-arm64.tar.gz"
      sha256 "338841e86245b55dcc38ba1ec4e691645847a2b3ee4f1eaf6ced1ab7a2480ce3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Mojo-Up/ai-workbench-releases/releases/download/v0.92.53/MojoUp-AI-Workbench-Node-0.92.53-linux-arm64.tar.gz"
      sha256 "10ff5f0ae896e06eac29933649f93c3ad9bde79309f0d7f8136db2b80dd5bda3"
    end
    on_intel do
      url "https://github.com/Mojo-Up/ai-workbench-releases/releases/download/v0.92.53/MojoUp-AI-Workbench-Node-0.92.53-linux-x64.tar.gz"
      sha256 "048f7eb145d3006df88f38e5a42fa62b493b4f2ea7b14c660a36a1f3897c3e10"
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
