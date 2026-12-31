cask "bibliotheca" do
  version "1.0.0"
  sha256 "38c16e76410177e3991b5de8ef29a3d2d7503637508085f70536f170ff7f9287"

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
