class Wheretoken < Formula
  desc "Local coding-agent token usage as a character table"
  homepage "https://github.com/rainhuang0220/whereToken"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rainhuang0220/whereToken/releases/download/v0.7.27/wheretoken_darwin_arm64.tar.gz"
      sha256 "dd5c1a6d1f5821c8246fef77796cadfa07b63c6dabe58fef750b6a4a198bf01e"
    end
    on_intel do
      url "https://github.com/rainhuang0220/whereToken/releases/download/v0.7.27/wheretoken_darwin_amd64.tar.gz"
      sha256 "12e4797454392b166afd31688216baa802b0bd8ff64ee31d703a0ca3ecfb41f3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rainhuang0220/whereToken/releases/download/v0.7.27/wheretoken_linux_arm64.tar.gz"
      sha256 "2dcdeaa7b021dac18bccf53412d39713831bda9269c0dd31d5a591e070853798"
    end
    on_intel do
      url "https://github.com/rainhuang0220/whereToken/releases/download/v0.7.27/wheretoken_linux_amd64.tar.gz"
      sha256 "7814d8730723f8dfbc6021f8c4760b6dea61e1365e502de5063ecc7b218e7f5b"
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
