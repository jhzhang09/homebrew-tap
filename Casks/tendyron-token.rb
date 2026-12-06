cask "tendyron-token" do
  version "0.5.3"

  on_arm do
    on_tahoe :or_older do
      sha256 "907d8f74179443a0d743707c388ec024185701b39c47dfa7a47023ded2c6711f"

      url "https://github.com/jhzhang09/homebrew-tap/releases/download/tendyron-token-v#{version}/TendyronTokenMac-#{version}-macos11-universal.pkg"

      pkg "TendyronTokenMac-#{version}-macos11-universal.pkg"
    end
    on_golden_gate :or_newer do
      sha256 "caf5dbd01db8f0b0cb2512411961fc7789fe58fb8283d77e47b16a7d13bd9e5e"

      url "https://github.com/jhzhang09/homebrew-tap/releases/download/tendyron-token-v#{version}/TendyronTokenMac-#{version}-macos27-arm64.pkg"

      pkg "TendyronTokenMac-#{version}-macos27-arm64.pkg"
    end
  end
  on_intel do
    sha256 "907d8f74179443a0d743707c388ec024185701b39c47dfa7a47023ded2c6711f"

    url "https://github.com/jhzhang09/homebrew-tap/releases/download/tendyron-token-v#{version}/TendyronTokenMac-#{version}-macos11-universal.pkg"

    pkg "TendyronTokenMac-#{version}-macos11-universal.pkg"
  end

  name "TendyronTokenHost"
  desc "CryptoTokenKit smart card extension and CCID driver for Tendyron OA Key"
  homepage "https://github.com/jhzhang09/homebrew-tap"

  livecheck do
    url :homepage
    regex(/^tendyron-token-v?(\d+(?:\.\d+)+)$/i)
    strategy :git
  end

  depends_on :macos

  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-drs", "com.apple.quarantine", "/Applications/TendyronTokenHost.app"],
        sudo: true
  end

  # pkgutil 卸载会按安装记录一并移除宿主内的 OA 桥接、扩展目录和系统级 Chrome/Edge 注册文件。
  uninstall quit:    "com.tendyron.oakey.host",
            pkgutil: "com.tendyron.oakey.installer"

  zap trash: [
    "~/Library/Logs/Tendyron/OABridge",
    "~/Library/Preferences/com.tendyron.oakey.host.plist",
    "~/Library/Saved Application State/com.tendyron.oakey.host.savedState",
  ]

  caveats <<~EOS
    Chrome / Microsoft Edge OA 登录助手需要手动加载一次：
      打开「天地融 OA Key」的“总览”页，按提示在 chrome://extensions 或 edge://extensions 加载
      /Applications/TendyronTokenHost.app/Contents/Resources/OAChromeExtension
    每次 brew upgrade 后，请在 chrome://extensions 或 edge://extensions 重新加载该扩展并刷新 OA 页面。
    卸载后请在浏览器中移除该扩展；安装时写入 System keychain 的企业 CA 证书不会自动删除，如需移除请在“钥匙串访问”的“系统”钥匙串中删除 Tendyron Root CA / Tendyron ERP CA。
  EOS
end
