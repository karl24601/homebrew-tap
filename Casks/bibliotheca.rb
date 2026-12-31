cask "bibliotheca" do
  version "1.0.0"
  sha256 "f52118431216767de39aca08b3f5091eed20326af2d3564ecffe7a5d82432850"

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
