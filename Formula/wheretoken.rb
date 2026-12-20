class Wheretoken < Formula
  desc "Local coding-agent token usage as a character table"
  homepage "https://github.com/rainhuang0220/whereToken"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rainhuang0220/whereToken/releases/download/v0.7.29/wheretoken_darwin_arm64.tar.gz"
      sha256 "e96dd1a81a2a832dbdce7993279506cbbfc3c1eb7b1221feb85b37fbdc0e2ff4"
    end
    on_intel do
      url "https://github.com/rainhuang0220/whereToken/releases/download/v0.7.29/wheretoken_darwin_amd64.tar.gz"
      sha256 "bae39fed33f8b8ae73bd3203ec0bf543fe45d638fc1996a387fdc85e0ff713d3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rainhuang0220/whereToken/releases/download/v0.7.29/wheretoken_linux_arm64.tar.gz"
      sha256 "58f0d037064de12421437e89b2ef9c0b30bbb46d2c60a5dce660865829825804"
    end
    on_intel do
      url "https://github.com/rainhuang0220/whereToken/releases/download/v0.7.29/wheretoken_linux_amd64.tar.gz"
      sha256 "af17d4f34eb7dcff1e43fba0faac0aabc1002a5025c49fc22f3c93a4f2612ee8"
    end
  end

  def install
    bin.install "wheretoken"
    bash_completion.install "completions/wheretoken.bash" => "wheretoken"
    zsh_completion.install "completions/_wheretoken"
    fish_completion.install "completions/wheretoken.fish"
  end

  test do
    assert_match "USAGE", shell_output("#{bin}/wheretoken --help")
  end
end
