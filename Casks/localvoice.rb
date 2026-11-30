cask "localvoice" do
  version "2.0.0"
  sha256 "82b22fbc57e7643583c506fcd2aca62dacf4e5f233deffee337e93dfa96d3102"

  url "https://github.com/Schereo/localvoice/releases/download/v#{version}/LocalVoice-v#{version}-arm64.dmg"
  name "LocalVoice"
  desc "Local dictation with Whisper, Parakeet and Qwen3-ASR"
  homepage "https://github.com/Schereo/localvoice"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "LocalVoice.app"

  uninstall quit: "com.localvoice.app"

  zap trash: [
    "~/.config/localvoice",
    "~/Library/Application Support/LocalVoice",
    "~/Library/Preferences/com.localvoice.app.plist",
  ]
end
