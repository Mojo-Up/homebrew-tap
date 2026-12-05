class MojoupNode < Formula
  desc "Headless AI Workbench node: runs agent teams on a machine without a screen"
  homepage "https://github.com/Mojo-Up/ai-workbench-releases"
  version "0.92.60"
  # Free to use, not open source (LICENSE in the releases repository); no SPDX identifier says that.
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Mojo-Up/ai-workbench-releases/releases/download/v0.92.60/MojoUp-AI-Workbench-Node-0.92.60-darwin-arm64.tar.gz"
      sha256 "50c45d7a8d77020565922167d9dedc0a48b378c266bcc8b2c0684896846a7559"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Mojo-Up/ai-workbench-releases/releases/download/v0.92.60/MojoUp-AI-Workbench-Node-0.92.60-linux-arm64.tar.gz"
      sha256 "1f19b30e360c9b923b0dc24fac5f8b73bc066455bde57f439b45bfeb5dc29789"
    end
    on_intel do
      url "https://github.com/Mojo-Up/ai-workbench-releases/releases/download/v0.92.60/MojoUp-AI-Workbench-Node-0.92.60-linux-x64.tar.gz"
      sha256 "beee6616f4c3cf3b37e696a0516a2e8733bdd6f43f58dcfedd0cd88b4423a7dc"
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
