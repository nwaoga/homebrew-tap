cask "gitify-desktop" do
  arch arm: "arm64", intel: "x64"

  version "3.0.0"
  sha256 arm:   "eacacea49a15634caa318017a30aa2ae88a581b99f6c48d5352bb2d04d5e5584",
         intel: "c670e6c7bdec6691953e777d68fe153cfff78ee0c0dccba7df54fc45e15e41f1"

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
