cask "bloodlight" do
  version "0.1.0"
  sha256 "e7ecd9c81ae6a8bdf7c1a6b89781cf99fbe03bbef2cd117b303fb7ca2aab4840"

  url "https://github.com/sutekimeppou/bloodlight/releases/download/v#{version}/Bloodlight-#{version}-arm64.zip"
  name "Bloodlight"
  desc "App launcher that bleeds"
  homepage "https://github.com/sutekimeppou/bloodlight"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Bloodlight.app"

  caveats <<~EOS
    Bloodlight isn't notarized by Apple. If macOS blocks it, open it once, then
    choose System Settings > Privacy & Security > Open Anyway.
  EOS
end
