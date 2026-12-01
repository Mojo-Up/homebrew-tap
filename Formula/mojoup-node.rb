class MojoupNode < Formula
  desc "Headless AI Workbench node: runs agent teams on a machine without a screen"
  homepage "https://github.com/Mojo-Up/ai-workbench-releases"
  version "0.92.56"
  # Free to use, not open source (LICENSE in the releases repository); no SPDX identifier says that.
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Mojo-Up/ai-workbench-releases/releases/download/v0.92.56/MojoUp-AI-Workbench-Node-0.92.56-darwin-arm64.tar.gz"
      sha256 "41d112ee54974271bc8793d22197f59a9bf23b0f5ebbc2d6860144eedc77a0a8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Mojo-Up/ai-workbench-releases/releases/download/v0.92.56/MojoUp-AI-Workbench-Node-0.92.56-linux-arm64.tar.gz"
      sha256 "5c40475f1657cf918b37bf994a938dbd1a67a8fc444b22e89d3801b3ef25e2bd"
    end
    on_intel do
      url "https://github.com/Mojo-Up/ai-workbench-releases/releases/download/v0.92.56/MojoUp-AI-Workbench-Node-0.92.56-linux-x64.tar.gz"
      sha256 "b015edbf660d2b58f34299fda047050a61a2cb5c29be02bc5e834d53574e12d6"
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
