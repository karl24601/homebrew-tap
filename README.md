# Bibliotheca for Homebrew

[Bibliotheca](https://github.com/karl24601/Bibliotheca) 是一款本地文献管理软件。此 Tap 仅提供 Apple Silicon 版，要求 macOS 13 或更高版本。

## 安装

```sh
brew tap karl24601/tap
brew install --cask karl24601/tap/bibliotheca
```

Homebrew 会按 [Cask](Casks/bibliotheca.rb) 中的 SHA-256 校验下载文件。1.0.0 仅使用本地签名，未经 Apple 公证，尚未在 Mac 上完成实机验证。首次打开前请阅读 [Mac 使用说明](https://github.com/karl24601/Bibliotheca/blob/main/MAC.md)。

## 更新与卸载

先退出应用并备份书库，再运行：

```sh
brew update
brew upgrade --cask karl24601/tap/bibliotheca
```

卸载使用 `brew uninstall --cask karl24601/tap/bibliotheca`。卸载后，`~/Library/Application Support/Bibliotheca/Data` 中的数据仍会保留。
