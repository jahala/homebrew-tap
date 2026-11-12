cask "conducted" do
  version "0.4.0"
  sha256 "aa9603fccd58bcc5a71d785ac5ec63b7a3aee88596c0996857417f434f5b18b4"

  url "https://github.com/jahala/conducted/releases/download/v#{version}/Conducted.dmg"
  name "Conducted"
  desc "Run coding agents in parallel, each in its own git worktree"
  homepage "https://jahala.github.io/conducted/"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :high_sierra"

  app "Conducted.app"

  zap trash: [
    "~/.conducted",
    "~/Library/Application Support/build.conducted.app",
    "~/Library/Caches/build.conducted.app",
    "~/Library/Preferences/build.conducted.app.plist",
    "~/Library/WebKit/build.conducted.app",
  ]
end
