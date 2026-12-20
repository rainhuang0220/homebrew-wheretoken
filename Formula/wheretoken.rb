class Wheretoken < Formula
  desc "Local coding-agent token usage as a character table"
  homepage "https://github.com/rainhuang0220/whereToken"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rainhuang0220/whereToken/releases/download/v0.7.30/wheretoken_darwin_arm64.tar.gz"
      sha256 "60048a78045ead3e32470695cb38bbcee3735b7e97fbc511d6b5ba3e63864934"
    end
    on_intel do
      url "https://github.com/rainhuang0220/whereToken/releases/download/v0.7.30/wheretoken_darwin_amd64.tar.gz"
      sha256 "54578f705526c1f4fa0ea8a4a560ec4232cbdbbf6d89f314f744d2e3cf378be1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rainhuang0220/whereToken/releases/download/v0.7.30/wheretoken_linux_arm64.tar.gz"
      sha256 "c3d065c2d1b486aa9a0b787a828520ec264aa2507a76aa548661340bb685afc1"
    end
    on_intel do
      url "https://github.com/rainhuang0220/whereToken/releases/download/v0.7.30/wheretoken_linux_amd64.tar.gz"
      sha256 "907ea968e81517df775750fa27da91959421f65b397cf9e42e37cc28aea37542"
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
