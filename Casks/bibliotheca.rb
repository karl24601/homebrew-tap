cask "bibliotheca" do
  version "1.0.0"
  sha256 "bd1a2d9bdc0649f183933f8661e0659e4b4d206727e1280064fe0bbbb94b1c5d"

  url "https://github.com/karl24601/Bibliotheca/releases/download/v#{version}/Bibliotheca-#{version}-macOS-arm64-Icon.zip"
  name "Bibliotheca"
  desc "Local reference and library manager"
  homepage "https://github.com/karl24601/Bibliotheca"

  depends_on arch: :arm64
  depends_on macos: ">= :ventura"

  app "Bibliotheca.app"

  caveats <<~EOS
    This build is ad hoc signed and has not been notarized.
    Native macOS verification is pending. Check the release notes before opening.
  EOS
end
