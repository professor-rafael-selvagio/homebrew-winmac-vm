cask "winmac-vm" do
  version "1.1.3"
  sha256 "06590b45cb17fcc400d2cb588b538d944b51e7e54c2e1c5083cc84ff7d432c47"

  url "https://github.com/professor-rafael-selvagio/winmac-vm/releases/download/v#{version}/WinMacVM-#{version}-arm64.dmg"
  name "WinMac VM"
  desc "Aplicativo nativo macOS (SwiftUI + QEMU/HVF) para virtualizar Windows 11 e Linux ARM64 no Apple Silicon"
  homepage "https://professor-rafael-selvagio.github.io/winmac-vm/"

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"
  depends_on formula: "qemu"

  app "WinMac VM.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/WinMac VM.app"],
                   sudo: false
  end

  zap trash: [
    "~/Library/Application Support/WindowsForMac",
  ]
end
