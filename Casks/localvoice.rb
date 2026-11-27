cask "localvoice" do
  version "1.4.0"
  sha256 "6b86e97efb434c5de48bfda14f69ace08a2f46a96cfd9dda6c20dc235fbc8b71"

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
