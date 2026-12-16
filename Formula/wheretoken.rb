class Wheretoken < Formula
  desc "Local coding-agent token usage as a character table"
  homepage "https://github.com/rainhuang0220/whereToken"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rainhuang0220/whereToken/releases/download/v0.7.24/wheretoken_darwin_arm64.tar.gz"
      sha256 "ad60731cdb15b75c5628053cae0ac42f2b83281b53da52afd64387ac07e682f3"
    end
    on_intel do
      url "https://github.com/rainhuang0220/whereToken/releases/download/v0.7.24/wheretoken_darwin_amd64.tar.gz"
      sha256 "8fc82bf852c9b46aca0aedfbf22a993a0303a7ddbb8a41449b03da90206dfdea"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rainhuang0220/whereToken/releases/download/v0.7.24/wheretoken_linux_arm64.tar.gz"
      sha256 "e5331ec45ebc03c7f07c5bf9af56e205fa60f5ce8a9ff16a8cde8c2d9d56eaaa"
    end
    on_intel do
      url "https://github.com/rainhuang0220/whereToken/releases/download/v0.7.24/wheretoken_linux_amd64.tar.gz"
      sha256 "fdf7017beedddcf62511fa7d8ee8fb540bcf05e3e56c23ed85c617381a937435"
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
