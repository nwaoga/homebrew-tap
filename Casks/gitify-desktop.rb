cask "gitify-desktop" do
  arch arm: "arm64", intel: "x64"

  version "2.0.1"
  sha256 arm:   "a9cb6ae9db66268000c2fcd021e0c4a3cc5cb8eb11c4bbd04ff5bb0180887be8",
         intel: "baac30059d5506c3cfc698d545705a27a78a65085ccca516796a30d08a73e070"

  url "https://github.com/nwaoga/gitify-downloads/releases/download/v#{version}/Gitify-#{version}-#{arch}.dmg"
  name "Gitify"
  desc "Local-first desktop Git client"
  homepage "https://github.com/nwaoga/gitify-downloads"

  livecheck do
    url :homepage
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :big_sur

  app "Gitify.app"

  uninstall quit: "dev.gitify.desktop"

  zap trash: [
    "~/Library/Application Support/Gitify",
    "~/Library/Application Support/gitify.desktop",
    "~/Library/Caches/gitify.desktop-updater",
    "~/Library/Logs/Gitify",
    "~/Library/Preferences/dev.gitify.desktop.plist",
    "~/Library/Saved Application State/dev.gitify.desktop.savedState",
  ]

  caveats <<~EOS
    Gitify is not signed or notarised by Apple, so macOS may block it on first
    launch. If that happens, open Terminal and run:
      xattr -cr "#{appdir}/Gitify.app"
    or right-click Gitify.app and choose Open.
  EOS
end
