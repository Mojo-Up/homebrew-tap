class MojoupNode < Formula
  desc "Headless AI Workbench node: runs agent teams on a machine without a screen"
  homepage "https://github.com/Mojo-Up/ai-workbench-releases"
  version "0.92.64"
  # Free to use, not open source (LICENSE in the releases repository); no SPDX identifier says that.
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Mojo-Up/ai-workbench-releases/releases/download/v0.92.64/MojoUp-AI-Workbench-Node-0.92.64-darwin-arm64.tar.gz"
      sha256 "29d6a14d7294be40e63e5c1ef528cef7a4194d1c4f0c68ea694b06b196a6ea41"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Mojo-Up/ai-workbench-releases/releases/download/v0.92.64/MojoUp-AI-Workbench-Node-0.92.64-linux-arm64.tar.gz"
      sha256 "4b1ee5da5d5cf347a7caa324b6e426196adbfeda193c9f670630c6ea41c68f29"
    end
    on_intel do
      url "https://github.com/Mojo-Up/ai-workbench-releases/releases/download/v0.92.64/MojoUp-AI-Workbench-Node-0.92.64-linux-x64.tar.gz"
      sha256 "6a8e2d392776ae2661da6aa323efc782df49494a4bf1981396be6292a9d4fd00"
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
