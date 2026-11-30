class MojoupNode < Formula
  desc "Headless AI Workbench node: runs agent teams on a machine without a screen"
  homepage "https://github.com/Mojo-Up/ai-workbench-releases"
  version "0.92.52"
  # Free to use, not open source (LICENSE in the releases repository); no SPDX identifier says that.
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Mojo-Up/ai-workbench-releases/releases/download/v0.92.52/MojoUp-AI-Workbench-Node-0.92.52-darwin-arm64.tar.gz"
      sha256 "a207881bc23052c1a758a63fbdf9ab92e940140af316bb3b92f59bd7e6daabd3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Mojo-Up/ai-workbench-releases/releases/download/v0.92.52/MojoUp-AI-Workbench-Node-0.92.52-linux-arm64.tar.gz"
      sha256 "627c2a854d3c35557c5f82783fc538c554f5b870c1c803ca521e63cdbd3193ab"
    end
    on_intel do
      url "https://github.com/Mojo-Up/ai-workbench-releases/releases/download/v0.92.52/MojoUp-AI-Workbench-Node-0.92.52-linux-x64.tar.gz"
      sha256 "22674bb8d6a5dcb3080f83b211aa25975b389dda4910492ed996f5f805aff5b5"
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
