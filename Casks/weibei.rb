cask "weibei" do
  version "0.0.7"
  arch arm: "arm64", intel: "x86_64"
  sha256 arm: "9e8c2120acf845e64ad5a5cfefa325abded02cf823120d9d578a8015153724d6", intel: "89f3c9e4f0fbc38bd2413b7cbabda9601563af5e32f4c3e48ae81eaaf322f599"

  url "https://github.com/WroughtMind/weibei/releases/download/v#{version}/WeiBei-#{version}-macOS-#{arch}.dmg"
  name "魏碑"
  desc "Source-grounded reading, learning, and note workspace"
  homepage "https://github.com/WroughtMind/weibei"

  depends_on macos: :sonoma

  app "魏碑.app"

  caveats <<~EOS
    魏碑 0.0.7 尚未经过 Apple 公证。Homebrew 会使用固定 SHA-256 校验下载文件，
    但不会替代 macOS 的首次启动确认。

    首次打开如被拦截，请先尝试打开一次，再前往：
    “系统设置 → 隐私与安全性 → 安全性 → 仍要打开”。

    这只为魏碑建立单应用例外，请勿关闭整个 Gatekeeper。
  EOS

end
