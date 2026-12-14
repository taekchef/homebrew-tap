cask "weibei" do
  version "0.0.8"
  arch arm: "arm64", intel: "x86_64"
  sha256 arm: "f47d8bd44efa21259b4e870261a3f8b13107a51b4708f2d43e5cc32cf6f282f4", intel: "84dd76d5d5671c20351e5bfd517abfe805c89371000c5cc604850e4923ac6ba5"

  url "https://github.com/WroughtMind/weibei/releases/download/v#{version}/WeiBei-#{version}-macOS-#{arch}.dmg"
  name "魏碑"
  desc "Source-grounded reading, learning, and note workspace"
  homepage "https://github.com/WroughtMind/weibei"

  depends_on macos: :sonoma

  app "魏碑.app"

  caveats <<~EOS
    魏碑 0.0.8 尚未经过 Apple 公证。Homebrew 会使用固定 SHA-256 校验下载文件，
    但不会替代 macOS 的首次启动确认。

    首次打开如被拦截，请先尝试打开一次，再前往：
    “系统设置 → 隐私与安全性 → 安全性 → 仍要打开”。

    这只为魏碑建立单应用例外，请勿关闭整个 Gatekeeper。
  EOS

end
