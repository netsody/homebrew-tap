cask "netsody-ui@beta" do
  version "1.0.0-rc.5"

  on_arm do
    sha256 "72eaec1d8b55fe7cb099a97f3b5d2c8f802d4977bb9c2d15aa8c837d073fafcf"

    url "https://download.netsody.io/binaries/macos-arm64/#{version}/Netsody%20UI.zip"
  end
  on_intel do
    sha256 "5828c2efe623b7d9097d8b960f2f2a98ff8905c2128c07039216d038a2f61d54"

    url "https://download.netsody.io/binaries/macos-amd64/#{version}/Netsody%20UI.zip"
  end

  name "netsody-ui"
  desc "Graphical interface for Netsody Zero Trust Network Access"
  homepage "https://netsody.io/"

  depends_on formula: "netsody"
  depends_on :macos

  app "Netsody UI.app"
end
