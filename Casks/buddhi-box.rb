cask "buddhi-box" do
  version "0.4.0"
  sha256 "115d1b7f22caff514846f0684ef37ce561ebbc06c5afb2df92d176ecd4c1b71c"

  url "https://models.buddhibox.app/app-downloads/v#{version}/Buddhi.Box-#{version}-macos-public.dmg"
  name "Buddhi Box"
  desc "Private, offline speech dictation for Apple Silicon Macs"
  homepage "https://buddhibox.app/"

  depends_on arch: :arm64

  app "Buddhi Box.app"

  zap trash: [
    "~/Library/Application Support/app.buddhibox.desktop",
    "~/Library/LaunchAgents/app.buddhibox.desktop.plist",
  ]
end
