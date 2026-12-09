class AgyPro < Formula
  desc "Zero-interruption multi-account pool, seamless 429 hot-swap & live session monitor for Antigravity CLI (agy)"
  homepage "https://github.com/Tiggy-Chan/agy-pro"
  version "0.1.7"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Tiggy-Chan/agy-pro/releases/download/v0.1.7/agy-pro-darwin-arm64"
      sha256 "5d4182c699f0041c7d2ebfa314998fe2b705d7ee50f553f89b997a7706333d6d"
    end
    on_intel do
      url "https://github.com/Tiggy-Chan/agy-pro/releases/download/v0.1.7/agy-pro-darwin-amd64"
      sha256 "e4ff3eb14a6c2f997a3df6985ffa69fdc97697c443fc9ed8aa26512aaacc0ca8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Tiggy-Chan/agy-pro/releases/download/v0.1.7/agy-pro-linux-arm64"
      sha256 "1195aa892afefbee41cebfda225b822588b4435d08718618b85494809fb40260"
    end
    on_intel do
      url "https://github.com/Tiggy-Chan/agy-pro/releases/download/v0.1.7/agy-pro-linux-amd64"
      sha256 "c9fe00cf26267fb70e7a883109c75810f3b16e5f3a013af0cbb7e03284a5d207"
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
