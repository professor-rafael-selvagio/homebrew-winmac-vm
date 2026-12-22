cask "winmac-vm" do
  version "1.2.0"
  sha256 "70e041b7693deaef63e87e61dfcb78dcfc6ae3a6c68ae5ce8b1ea76b7412e466"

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
