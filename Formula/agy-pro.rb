class AgyPro < Formula
  desc "Zero-interruption multi-account pool, seamless 429 hot-swap & live session monitor for Antigravity CLI (agy)"
  homepage "https://github.com/Tiggy-Chan/agy-pro"
  version "0.1.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Tiggy-Chan/agy-pro/releases/download/v0.1.0/agy-pro-darwin-arm64"
      sha256 "b98474f965134b95924b631308c870f581c36a4643277c0400a5ff00469ef3f2"
    end
    on_intel do
      url "https://github.com/Tiggy-Chan/agy-pro/releases/download/v0.1.0/agy-pro-darwin-amd64"
      sha256 "243412c2707f2c37b171338de9c12e71971cdb300f3eef3e761ed170e153de3e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Tiggy-Chan/agy-pro/releases/download/v0.1.0/agy-pro-linux-arm64"
      sha256 "b14d07562a424ce37c85a93f6cf01247f0cedaa6d345bc50fbfa17079871c56e"
    end
    on_intel do
      url "https://github.com/Tiggy-Chan/agy-pro/releases/download/v0.1.0/agy-pro-linux-amd64"
      sha256 "219d4b37fa2a665a0ac66688789c97be5472af13dea3ec4c5c93eecd72078ed7"
    end
  end

  def install
    bin.install Dir["agy-pro-*"].first => "agy-pro"
  end

  def caveats
    <<~EOS
      agy-pro requires Google's official Antigravity CLI (`agy`) installed locally.
      Run `agy-pro doctor` to verify your environment and `agy-pro auth login` to add accounts.
    EOS
  end

  test do
    assert_match "agy-pro", shell_output("#{bin}/agy-pro --version")
  end
end
