cask "buddhi-box" do
  version "0.4.1"
  sha256 "679a29083a8bcbf5cd6a91952f49b28058536016a8fa463f80f2e4e65eac796e"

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
