cask "gitify-desktop" do
  arch arm: "arm64", intel: "x64"

  version "2.1.0"
  sha256 arm:   "8ed5551a2fa1d63a649730183b24b2a836441b38600b7036a76caaffbaa073ec",
         intel: "0217ed55201748c331e980471cbbb655bc58499a40b74d8b93ff7458d3c00267"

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
