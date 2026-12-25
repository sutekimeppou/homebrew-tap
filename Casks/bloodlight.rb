cask "bloodlight" do
  version "0.2.0"
  sha256 "f277f5e614fd0eb6590b8c9528817a8920ab4d461876bd4751ae88ff9b7b1801"

  url "https://github.com/sutekimeppou/bloodlight/releases/download/v#{version}/Bloodlight-#{version}-arm64.zip"
  name "Bloodlight"
  desc "App launcher that bleeds"
  homepage "https://github.com/sutekimeppou/bloodlight"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Bloodlight.app"

  caveats <<~EOS
    Bloodlight is ad-hoc signed but not notarized by Apple, so Gatekeeper blocks
    the first launch. Approve it in System Settings > Privacy & Security > Open Anyway.
  EOS
end
