cask "netsody-ui@beta" do
  version "1.0.0-rc.5"

  on_arm do
    sha256 "c60e7ef179248fca7241adbc354a20329a3c42d6b1bb06941de0f79529137d3e"

    url "https://download.netsody.io/binaries/macos-arm64/#{version}/Netsody%20UI.zip"
  end
  on_intel do
    sha256 "42da6e31c17e5b4b323e193007578a72ab74c7de12b6fd384da81896cffecbe9"

    url "https://download.netsody.io/binaries/macos-amd64/#{version}/Netsody%20UI.zip"
  end

  name "netsody-ui"
  desc "Graphical interface for Netsody Zero Trust Network Access"
  homepage "https://netsody.io/"

  depends_on formula: "netsody-beta"
  depends_on :macos

  app "Netsody UI.app"
end
