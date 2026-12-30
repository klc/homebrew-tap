cask "shellvibe" do
  version "1.18.0"
  sha256 "add3bbb78a66269ae2c9efbcc46e342540175e6c3cd5e9fec3eff340abea4d6b"

  url "https://github.com/klc/shellvibe/releases/download/v#{version}/ShellVibe-#{version}-macos.dmg"
  name "ShellVibe"
  desc "Terminal, SSH and SFTP client"
  homepage "https://shellvibe.dev/"

  depends_on arch: :arm64
  depends_on macos: :monterey

  app "ShellVibe.app"

  zap trash: [
    "~/Library/Application Support/dev.shellvibe.app",
    "~/Library/Caches/dev.shellvibe.app",
    "~/Library/HTTPStorages/dev.shellvibe.app",
    "~/Library/Preferences/dev.shellvibe.app.plist",
    "~/Library/Saved Application State/dev.shellvibe.app.savedState",
  ]
end
