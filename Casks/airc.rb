cask "airc" do
  version "0.1.0"
  sha256 "63a621f03b16e39723634edc5d7c1fcd56844e909b45f95a4c2c18480bd25b51"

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
