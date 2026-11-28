class AgyPro < Formula
  desc "Zero-interruption multi-account pool, seamless 429 hot-swap & live session monitor for Antigravity CLI (agy)"
  homepage "https://github.com/Tiggy-Chan/agy-pro"
  version "0.1.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Tiggy-Chan/agy-pro/releases/download/v0.1.0/agy-pro-darwin-arm64"
      sha256 "a57536ca41241737249b2d73a4ee91069b223ac608af9fc418f7ad640cd485b0"
    end
    on_intel do
      url "https://github.com/Tiggy-Chan/agy-pro/releases/download/v0.1.0/agy-pro-darwin-amd64"
      sha256 "329433a26adba7bf3772e44b0d16129cec3838b475c2c9df14ac42bf34744caf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Tiggy-Chan/agy-pro/releases/download/v0.1.0/agy-pro-linux-arm64"
      sha256 "adceb942aec56c2c1e96ea8ce0dd1b320821fa9ae8b5de14deb5e5501cc5bd0f"
    end
    on_intel do
      url "https://github.com/Tiggy-Chan/agy-pro/releases/download/v0.1.0/agy-pro-linux-amd64"
      sha256 "143bc283db32a4defbddd4c166c62813a6b58cddede5d69e14296031b9d56949"
    end
  end

  def install
    bin.install Dir["agy-pro-*"].first => "agy-pro"
  end

  test do
    assert_match "agy-pro", shell_output("#{bin}/agy-pro --version")
  end
end
