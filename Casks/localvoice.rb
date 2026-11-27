cask "localvoice" do
  version "1.3.0"
  sha256 "24a1cf4ac77661b3edc9781061b14fca510e940c59b5085b719ca31d53b7b98d"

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
