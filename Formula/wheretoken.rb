class Wheretoken < Formula
  desc "Local coding-agent token usage as a character table"
  homepage "https://github.com/rainhuang0220/whereToken"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rainhuang0220/whereToken/releases/download/v0.7.25/wheretoken_darwin_arm64.tar.gz"
      sha256 "86d832f5d1fb22429a33b461d970c6cb7dd1285edc2fdca8023ceefa25ded3a8"
    end
    on_intel do
      url "https://github.com/rainhuang0220/whereToken/releases/download/v0.7.25/wheretoken_darwin_amd64.tar.gz"
      sha256 "4c2294102c9287f3fe6b3ef5c730a76a846f2e2ecbdee45b2639d438dcfb8487"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rainhuang0220/whereToken/releases/download/v0.7.25/wheretoken_linux_arm64.tar.gz"
      sha256 "9f6f153b7616fcdbf13fe44f261e9187033b317010485acc46e4ebcdaf2985c0"
    end
    on_intel do
      url "https://github.com/rainhuang0220/whereToken/releases/download/v0.7.25/wheretoken_linux_amd64.tar.gz"
      sha256 "4d26ff8dec4d343624a32fcde106724d9e87a3ef9f99d3cf6cccb2bfa361e576"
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
