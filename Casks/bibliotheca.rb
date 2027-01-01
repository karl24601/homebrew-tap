cask "bibliotheca" do
  version "1.0.0"
  sha256 "e96ee1e0e8e883749d499ad05033df6cc3df8c47033ec221a00d0dfab1c0bd70"

  url "https://github.com/karl24601/Bibliotheca/releases/download/v#{version}/Bibliotheca-#{version}-macOS-arm64.zip"
  name "Bibliotheca"
  desc "Local reference and library manager"
  homepage "https://github.com/karl24601/Bibliotheca"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Bibliotheca.app"

  caveats <<~EOS
    This build is ad hoc signed and has not been notarized.
    Native macOS verification is pending. Check the release notes before opening.
  EOS
end
