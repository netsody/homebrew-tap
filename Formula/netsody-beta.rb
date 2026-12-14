class NetsodyBeta < Formula
  desc "Zero Trust Network Access for users, devices, services, and private networks"
  homepage "https://netsody.io"
  version "1.0.0-rc.5"

  on_macos do
    on_arm do
      url "https://download.netsody.io/binaries/macos-arm64/1.0.0-rc.5/netsody"
      sha256 "374390f04d6d3dd95dbcc1ff1f2b966242f86f57275bf8e181cccef8907b960d"
    end

    on_intel do
      url "https://download.netsody.io/binaries/macos-amd64/1.0.0-rc.5/netsody"
      sha256 "4cbf5691130f8d79a7b737280d2dab7a54931428304d63dd4753f42c9d65c2a8"
    end
  end

  on_linux do
    on_intel do
      if Hardware::CPU.is_64_bit?
        url "https://download.netsody.io/binaries/linux-amd64/1.0.0-rc.5/netsody"
        sha256 "aeaa3cf9fc059ea316945a9af26fc3861eda4f902ccf5867aa48a246c78ebed5"
      end
    end

    on_arm do
      if Hardware::CPU.is_64_bit?
        url "https://download.netsody.io/binaries/linux-arm64/1.0.0-rc.5/netsody"
        sha256 "5effe0896b8e91b15c9d7cc0e8244124e8199c2c3dbc355469fb597ab3fded8e"
      else
        url "https://download.netsody.io/binaries/linux-armv7/1.0.0-rc.5/netsody"
        sha256 "fca2c6237a0d7c483b52f2126983fe81e57674dc0dd5b5982c0d77197a2b4766"
      end
    end
  end

  conflicts_with "drasyl/tap/drasyl", because: "both install conflicting TUN devices"
  conflicts_with "netsody/tap/netsody", because: "both install `netsody` binaries"

  def install
    mv Dir["*"].first, "netsody"
    bin.install "netsody"
  end

  def caveats
    <<~EOS
      If you upgrade from 1.0.0-rc.4 or earlier with an existing external root LaunchDaemon,
      the old `--token` option may require removing and recreating the service.
      Reinstalling this formula alone is not enough. See:
        https://github.com/netsody/homebrew-tap/blob/master/UPGRADE.md#repair-a-100-rc4-launchdaemon-after-upgrading-to-100-rc5-macos
    EOS
  end

  test do
    # Check that the netsody version command executes successfully
    system "#{bin}/netsody", "version"
  end
end
