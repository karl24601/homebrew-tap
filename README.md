# Bibliotheca · Homebrew Tap

自建 Tap，适用 Apple Silicon 原生 Homebrew。应用最低要求 macOS 13，Homebrew 自身的[系统要求](https://docs.brew.sh/Installation)也须满足。仅提供 ARM64，未提供 Intel 版本。

## 安装与核验

先审阅 [Cask](Casks/bibliotheca.rb) 和[发布页](https://github.com/karl24601/Bibliotheca/releases/tag/v1.0.0)的校验值。安装使用全名，避免同名冲突。Homebrew 下载时会校验 ZIP 的 SHA-256。请先备份已有书库，并退出已安装的程序。

```sh
brew tap karl24601/tap
brew info --cask karl24601/tap/bibliotheca
brew install --cask karl24601/tap/bibliotheca
codesign --verify --deep --strict --verbose=2 /Applications/Bibliotheca.app
```

默认安装位置如上。若自定义应用目录，请替换路径。手动下载时在 ZIP 所在目录执行以下命令，将结果与发布页和 Cask 相互核对。

```sh
shasum -a 256 Bibliotheca-1.0.0-macOS-arm64.zip
```

预期为 `171f01fad6ced5edda82be2354315e227f4cc6adf23f9fa2377b24c124eea4aa`。此版本只有 ad hoc 签名，无 Developer ID 和 Apple 公证。Linux 静态检查已完成，尚无 Apple 原生验签和实机启动结果。即使哈希匹配，macOS 也可能阻止启动。若校验失败或系统拦截，请停止并向维护者报告，保留安全设置。

## 更新与卸载

```sh
brew update
brew outdated --cask karl24601/tap/bibliotheca
brew upgrade --cask karl24601/tap/bibliotheca
```

卸载使用 `brew uninstall --cask karl24601/tap/bibliotheca`。此 Cask 不清理用户目录。数据位于 `~/Library/Application Support/Bibliotheca/Data`，外部书库另行备份。

维护时先发布新 ZIP，再更新 Cask 的版本、URL 和实际哈希。参考 [Taps](https://docs.brew.sh/Taps)、[维护 Tap](https://docs.brew.sh/How-to-Create-and-Maintain-a-Tap) 和 [Cask Cookbook](https://docs.brew.sh/Cask-Cookbook)。
