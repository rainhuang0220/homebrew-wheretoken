class Wheretoken < Formula
  desc "Local coding-agent token usage as a character table"
  homepage "https://github.com/rainhuang0220/whereToken"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rainhuang0220/whereToken/releases/download/v0.7.26/wheretoken_darwin_arm64.tar.gz"
      sha256 "33789e622672637c52c73a99a1121553943a5111d5c05354b7ddf01dc5e7404e"
    end
    on_intel do
      url "https://github.com/rainhuang0220/whereToken/releases/download/v0.7.26/wheretoken_darwin_amd64.tar.gz"
      sha256 "4b05e0257a5bc2bfcc294d7ec4e3f47ddcd9f73ccb4265c22f4b0649e1e65823"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rainhuang0220/whereToken/releases/download/v0.7.26/wheretoken_linux_arm64.tar.gz"
      sha256 "7f5598fa3c122a0ae03a9ae19b29e0b9ef4f94cc697ed440dbe6fc31c24a11d3"
    end
    on_intel do
      url "https://github.com/rainhuang0220/whereToken/releases/download/v0.7.26/wheretoken_linux_amd64.tar.gz"
      sha256 "aed0ce5219e0d8f25c3e1912fbbc7d97d9ea9fce7294fe780ea5db8b1aaba02d"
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
