class MojoupNode < Formula
  desc "Headless AI Workbench node: runs agent teams on a machine without a screen"
  homepage "https://github.com/Mojo-Up/ai-workbench-releases"
  version "0.92.55"
  # Free to use, not open source (LICENSE in the releases repository); no SPDX identifier says that.
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Mojo-Up/ai-workbench-releases/releases/download/v0.92.55/MojoUp-AI-Workbench-Node-0.92.55-darwin-arm64.tar.gz"
      sha256 "0bf5a75dcce74a4462c70d89e324c6ae1e273797fa07813deaf62b280650c52e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Mojo-Up/ai-workbench-releases/releases/download/v0.92.55/MojoUp-AI-Workbench-Node-0.92.55-linux-arm64.tar.gz"
      sha256 "1f339751102f71d0dcc6610f7417923fd40c35423f5cfe278ed0e5b96f34e8b3"
    end
    on_intel do
      url "https://github.com/Mojo-Up/ai-workbench-releases/releases/download/v0.92.55/MojoUp-AI-Workbench-Node-0.92.55-linux-x64.tar.gz"
      sha256 "e3b440c2e7281143e32b9eba2b39c3797b4859e6d16bcc2bd3d385c989ef363f"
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
