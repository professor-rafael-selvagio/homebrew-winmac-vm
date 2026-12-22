cask "winmac-vm" do
  version "1.1.1"
  sha256 "fd3d37d98673675d676aaa8095b7e674c6cc1c04b0581796755567c85d6d4bfd"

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
