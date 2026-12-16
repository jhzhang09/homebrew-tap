cask "tendyron-token" do
  version "0.5.8"

  on_arm do
    on_tahoe :or_older do
      sha256 "c4b3e6c73c48568f34712bf36255d3463874cb512f4a02687e421bfc9474faa6"

      url "https://github.com/jhzhang09/homebrew-tap/releases/download/tendyron-token-v#{version}/TendyronTokenMac-#{version}-macos11-universal.pkg"

      pkg "TendyronTokenMac-#{version}-macos11-universal.pkg"
    end
    on_golden_gate :or_newer do
      sha256 "814740b3cf2b5da592539aabf55fd496c2f31a83f9876fa1b79074ed9d1fe458"

      url "https://github.com/jhzhang09/homebrew-tap/releases/download/tendyron-token-v#{version}/TendyronTokenMac-#{version}-macos27-arm64.pkg"

      pkg "TendyronTokenMac-#{version}-macos27-arm64.pkg"
    end
  end
  on_intel do
    sha256 "c4b3e6c73c48568f34712bf36255d3463874cb512f4a02687e421bfc9474faa6"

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
    Safari 18.4+（系统内置扩展）：
      若本机登录钥匙串中存在唯一的 Apple 签名证书，安装或 brew upgrade 时会自动原地重签（首次会弹出钥匙串授权框，点“始终允许”后即可无感复用；无证书则静默跳过，不影响 Chrome / Edge / Outlook）。
      安装后打开「天地融 OA Key」的“总览”页点击“Safari 扩展”（或进入 Safari“设置 -> 扩展”），勾选“天地融 OA 登录助手”，并在访问 OA 时授予站点权限。
      如未进行本机重签且未通过 Developer ID 公证，需先在 Safari“开发者”设置中开启“允许未签名的扩展”。
    Chrome / Microsoft Edge OA 登录助手需要手动加载一次：
      打开「天地融 OA Key」的“总览”页，按提示在 chrome://extensions 或 edge://extensions 加载
      /Applications/TendyronTokenHost.app/Contents/Resources/OAChromeExtension
    每次 brew upgrade 后，请在 chrome://extensions 或 edge://extensions 重新加载该扩展并刷新 OA 页面（Safari 扩展会随主程序自动更新）。
    卸载后请在浏览器中移除对应扩展；安装时写入 System keychain 的企业 CA 证书不会自动删除，如需移除请在“钥匙串访问”的“系统”钥匙串中删除 Tendyron Root CA / Tendyron ERP CA。
  EOS
end
