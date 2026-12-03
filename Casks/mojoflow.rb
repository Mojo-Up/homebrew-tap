cask "mojoflow" do
  version "0.12.6"
  sha256 "8e297ac9bfb7a439bc6cc0cb2572701433d9bda9e530fdd57f1b2796e7b1e248"

  url "https://github.com/Mojo-Up/mojoflow-releases/releases/download/v#{version}/MojoFlow-#{version}-mac-arm64.zip"
  name "MojoFlow"
  desc "Push-to-talk dictation that runs entirely on your Mac"
  homepage "https://github.com/Mojo-Up/mojoflow-releases"

  livecheck do
    url "https://github.com/Mojo-Up/mojoflow-releases/releases"
    strategy :github_latest
  end

  # Homebrew owns the install on a Mac: the app points at `brew upgrade --cask mojoflow` there.
  auto_updates false
  depends_on macos: :sonoma
  depends_on arch: :arm64

  app "MojoFlow.app"

  zap trash: [
    "~/Library/Application Support/MojoFlow",
    "~/Library/Caches/au.com.mojoup.MojoFlow",
    "~/Library/Preferences/au.com.mojoup.MojoFlow.plist",
    "~/Library/Saved Application State/au.com.mojoup.MojoFlow.savedState",
  ]
end
