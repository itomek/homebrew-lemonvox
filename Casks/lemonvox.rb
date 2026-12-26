# frozen_string_literal: true

cask "lemonvox" do
  version "0.11.0"
  sha256 "3fd7a4e23e3e59a5ef7b4c2b45f2a24f75803df55c691d7b53311eb2724a6fd7"

  url "https://github.com/itomek/lemonvox/releases/download/v#{version}/LemonVox-#{version}-arm64.zip"
  name "LemonVox"
  desc "Desktop dictation with built-in Lemonade"
  homepage "https://github.com/itomek/lemonvox"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "LemonVox.app"

  caveats <<~EOS
    Includes built-in Lemonade. You can also connect to an existing compatible
    local or remote server. Choose transcription and cleanup models in Settings.
    Grant microphone consent when starting dictation. Use Settings > Diagnostics >
    Accessibility... for macOS input and paste permissions.
    Installs as LemonVox.app. Use Homebrew once for the filename migration;
    the first in-app update can retain the old filename.
  EOS
end
