class MojoupNode < Formula
  desc "Headless AI Workbench node: runs agent teams on a machine without a screen"
  homepage "https://github.com/Mojo-Up/ai-workbench-releases"
  version "0.92.61"
  # Free to use, not open source (LICENSE in the releases repository); no SPDX identifier says that.
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Mojo-Up/ai-workbench-releases/releases/download/v0.92.61/MojoUp-AI-Workbench-Node-0.92.61-darwin-arm64.tar.gz"
      sha256 "70eded2e473f8878e6dcb03997bd8d9be79df81f7a84b38a7ac4512fe4881c0f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Mojo-Up/ai-workbench-releases/releases/download/v0.92.61/MojoUp-AI-Workbench-Node-0.92.61-linux-arm64.tar.gz"
      sha256 "1e7f2165399c44d0c3a2fb9225110b3df877cd43640161108e9c5248f9f064d5"
    end
    on_intel do
      url "https://github.com/Mojo-Up/ai-workbench-releases/releases/download/v0.92.61/MojoUp-AI-Workbench-Node-0.92.61-linux-x64.tar.gz"
      sha256 "74d88343522b3f56616a6a4b8ccc2818a7528f764bc342288a2b8fa8668e6d8b"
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
