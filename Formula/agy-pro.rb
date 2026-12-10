class AgyPro < Formula
  desc "Zero-interruption multi-account pool, seamless 429 hot-swap & live session monitor for Antigravity CLI (agy)"
  homepage "https://github.com/Tiggy-Chan/agy-pro"
  version "0.1.10"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Tiggy-Chan/agy-pro/releases/download/v0.1.10/agy-pro-darwin-arm64"
      sha256 "dc497e7b2e3d05d4aed6a28e028517a13ac1bf66683949071ac2018cc07e0087"
    end
    on_intel do
      url "https://github.com/Tiggy-Chan/agy-pro/releases/download/v0.1.10/agy-pro-darwin-amd64"
      sha256 "737e0ae5f0562d6821d9a3de5d40ea49f87050920f7c4964c7e27c1d15ef8e5f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Tiggy-Chan/agy-pro/releases/download/v0.1.10/agy-pro-linux-arm64"
      sha256 "eb321f16eb33b2384841b410d9e51ee476e085c0960c9530b804db090a243e6f"
    end
    on_intel do
      url "https://github.com/Tiggy-Chan/agy-pro/releases/download/v0.1.10/agy-pro-linux-amd64"
      sha256 "b6d4b99305b331367abb4b31ef14afeb5a4195bd2472fc5d96c3a1038ceac23e"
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
