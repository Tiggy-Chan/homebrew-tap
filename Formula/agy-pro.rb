class AgyPro < Formula
  desc "Zero-interruption multi-account pool, seamless 429 hot-swap & live session monitor for Antigravity CLI (agy)"
  homepage "https://github.com/Tiggy-Chan/agy-pro"
  version "0.1.1"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Tiggy-Chan/agy-pro/releases/download/v0.1.1/agy-pro-darwin-arm64"
      sha256 "45ae2a0bb4c0e9cd04e22a636d473a26a2edf8ab82d3abdd2b8131642ea0dd1f"
    end
    on_intel do
      url "https://github.com/Tiggy-Chan/agy-pro/releases/download/v0.1.1/agy-pro-darwin-amd64"
      sha256 "7b77dd41bfda1d8de1e51ef65a4c4d78cb9fe0e9a12c2f18a4cd18d6fb66519b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Tiggy-Chan/agy-pro/releases/download/v0.1.1/agy-pro-linux-arm64"
      sha256 "5d01a6152dd90e18731211aad75babf2e17cada37e6330ff265990eeb3b83553"
    end
    on_intel do
      url "https://github.com/Tiggy-Chan/agy-pro/releases/download/v0.1.1/agy-pro-linux-amd64"
      sha256 "bc767294ab596872e4fca2e62af847d1c3927c7e33cf60ba225daba79464ead1"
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
