class MojoupNode < Formula
  desc "Headless AI Workbench node: runs agent teams on a machine without a screen"
  homepage "https://github.com/Mojo-Up/ai-workbench-releases"
  version "0.92.66"
  # Free to use, not open source (LICENSE in the releases repository); no SPDX identifier says that.
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Mojo-Up/ai-workbench-releases/releases/download/v0.92.66/MojoUp-AI-Workbench-Node-0.92.66-darwin-arm64.tar.gz"
      sha256 "37731ba434b96df1825bd6b22aa64865fd77558608af8daf5a73c4759a9a595b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Mojo-Up/ai-workbench-releases/releases/download/v0.92.66/MojoUp-AI-Workbench-Node-0.92.66-linux-arm64.tar.gz"
      sha256 "d9d6fbda14b2483decbe5fe022d8a764fab476ac72443d2a454f525a2ee6ff3d"
    end
    on_intel do
      url "https://github.com/Mojo-Up/ai-workbench-releases/releases/download/v0.92.66/MojoUp-AI-Workbench-Node-0.92.66-linux-x64.tar.gz"
      sha256 "c85255ef82617b91fefe38d7fefad5aeafee92a4d46ad002b2461d47c38a95e3"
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
