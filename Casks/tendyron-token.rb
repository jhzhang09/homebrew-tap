cask "tendyron-token" do
  version "0.6.2"

  on_arm do
    on_tahoe :or_older do
      sha256 "a4c7c83362be86ee57f047e21e32bedd98276bdc7125d8f94281a9bb4d8c7e34"

      url "https://github.com/jhzhang09/homebrew-tap/releases/download/tendyron-token-v#{version}/TendyronTokenMac-#{version}-macos11-universal.pkg"

      pkg "TendyronTokenMac-#{version}-macos11-universal.pkg"
    end
    on_golden_gate :or_newer do
      sha256 "381fded2c46d67353f28884bdb0fabcd2fdb23c8f5a57c87443fb69b462742c8"

      url "https://github.com/jhzhang09/homebrew-tap/releases/download/tendyron-token-v#{version}/TendyronTokenMac-#{version}-macos27-arm64.pkg"

      pkg "TendyronTokenMac-#{version}-macos27-arm64.pkg"
    end
  end
  on_intel do
    sha256 "a4c7c83362be86ee57f047e21e32bedd98276bdc7125d8f94281a9bb4d8c7e34"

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
    run "/bin/zsh",
        args:         ["/Applications/TendyronTokenHost.app/Contents/Resources/report-signing-status.zsh"],
        must_succeed: false,
        print_stdout: true
  end

  # pkgutil 卸载会按安装记录一并移除宿主内的 OA 桥接、扩展目录和系统级 Chrome/Edge 注册文件。
  uninstall quit:    "com.tendyron.oakey.host",
            pkgutil: "com.tendyron.oakey.installer",
            delete:  "/Library/Application Support/Tendyron/resign-status"

  zap trash: [
    "~/Library/Logs/Tendyron/OABridge",
    "~/Library/Preferences/com.tendyron.oakey.host.plist",
    "~/Library/Saved Application State/com.tendyron.oakey.host.savedState",
  ]

  caveats <<~EOS
    Safari 18.4+（系统内置扩展）：
      本次安装的签名结果已输出在上方安装日志中，也可打开「天地融 OA Key」的“总览”页查看当前签名状态与对应的启用指引。
      启用入口：在“总览”页点击“Safari 扩展”（或进入 Safari“设置 -> 扩展”），勾选“天地融 OA 登录助手”，并在访问 OA 时授予站点权限。
    Chrome / Microsoft Edge OA 登录助手需要手动加载一次：
      打开「天地融 OA Key」的“总览”页，按提示在 chrome://extensions 或 edge://extensions 加载
      /Applications/TendyronTokenHost.app/Contents/Resources/OAChromeExtension
    每次 brew upgrade 后，请在 chrome://extensions 或 edge://extensions 重新加载该扩展并刷新 OA 页面（Safari 扩展会随主程序自动更新）。
    卸载后请在浏览器中移除对应扩展；安装时写入 System keychain 的企业 CA 证书不会自动删除，如需移除请在“钥匙串访问”的“系统”钥匙串中删除 Tendyron Root CA / Tendyron ERP CA。
  EOS
end
