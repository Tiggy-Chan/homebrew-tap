class AgyPro < Formula
  desc "Zero-interruption multi-account pool, seamless 429 hot-swap & live session monitor for Antigravity CLI (agy)"
  homepage "https://github.com/Tiggy-Chan/agy-pro"
  version "0.1.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Tiggy-Chan/agy-pro/releases/download/v0.1.0/agy-pro-darwin-arm64"
      sha256 "6269821849b5a290649d996d5bf804503295c94c55de7e44846b0d3bddd9e35f"
    end
    on_intel do
      url "https://github.com/Tiggy-Chan/agy-pro/releases/download/v0.1.0/agy-pro-darwin-amd64"
      sha256 "0c13ffeede1619bb7a9bb3896ce05629b66791d2f90a61c389c153cde681a19e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/Tiggy-Chan/agy-pro/releases/download/v0.1.0/agy-pro-linux-arm64"
      sha256 "9fb8d9aaed8d12066e306d6abd216055b46f6dd5086df1d3b7c893fbafd0c978"
    end
    on_intel do
      url "https://github.com/Tiggy-Chan/agy-pro/releases/download/v0.1.0/agy-pro-linux-amd64"
      sha256 "875abc0a409166bc7048da36859d92c0d3666a95b988b582eb37f983729eefa3"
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
