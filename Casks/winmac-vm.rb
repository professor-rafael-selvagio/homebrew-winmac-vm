cask "winmac-vm" do
  version "1.1.2"
  sha256 "f6b920f11631b9b75310b6173e85f865761acbb16597c465b7f3e7bbfe4d9c8f"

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
