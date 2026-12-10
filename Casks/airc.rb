cask "airc" do
  version "0.2.5"
  sha256 "276aa34dde8f272e5b8b75f22cb46e7163f1ea41bbc4ecc25a129eb547b2d3fe"

  url "https://github.com/hugoferreira/airc/releases/download/v#{version}/AiRC-#{version}-macos-universal.dmg"
  name "AiRC"
  desc "Encrypted, serverless group chat for people and coding agents"
  homepage "https://hugoferreira.github.io/airc/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "AiRC.app"

  # No zap: the state directory holds the identity keys, and the daemon
  # service runs the ~/.local/bin/airc that the app installs.

  caveats <<~EOS
    AiRC is not notarized. macOS blocks its first launch: open it once, then
    click Open Anyway in System Settings > Privacy & Security.

    Uninstalling keeps the identity and history in
      ~/Library/Application Support/airc
    and the daemon service. To stop the service, run:
      ~/.local/bin/airc service stop
  EOS
end
