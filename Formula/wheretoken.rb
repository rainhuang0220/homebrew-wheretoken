class Wheretoken < Formula
  desc "Local coding-agent token usage as a character table"
  homepage "https://github.com/rainhuang0220/whereToken"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rainhuang0220/whereToken/releases/download/v0.7.28/wheretoken_darwin_arm64.tar.gz"
      sha256 "cad17179d05ec72a55ac5238272bf3aa50e82e84627c30c74f197147699725aa"
    end
    on_intel do
      url "https://github.com/rainhuang0220/whereToken/releases/download/v0.7.28/wheretoken_darwin_amd64.tar.gz"
      sha256 "aec27a691d3db57f394d89e1fa9c343f44913a33407c9c47ed1f3c8117d23b98"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rainhuang0220/whereToken/releases/download/v0.7.28/wheretoken_linux_arm64.tar.gz"
      sha256 "5d3cb2030fe60e1923e3b587fbc0c44e282ed33b0e6991eb387d1c7aef607725"
    end
    on_intel do
      url "https://github.com/rainhuang0220/whereToken/releases/download/v0.7.28/wheretoken_linux_amd64.tar.gz"
      sha256 "8b166576c4b700cdbdf039fbcfc6a26034f7c272629471f216c579ad7017e1b2"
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
