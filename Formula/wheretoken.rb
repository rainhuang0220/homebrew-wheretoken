class Wheretoken < Formula
  desc "Local coding-agent token usage as a character table"
  homepage "https://github.com/rainhuang0220/whereToken"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rainhuang0220/whereToken/releases/download/v0.7.23/wheretoken_darwin_arm64.tar.gz"
      sha256 "d8f5a06f2659fd4351c640b82b9fc4ed962a75a9f34b8843bc7e3f6fbfc8cb2f"
    end
    on_intel do
      url "https://github.com/rainhuang0220/whereToken/releases/download/v0.7.23/wheretoken_darwin_amd64.tar.gz"
      sha256 "107ed5c775da1de5bf4d6765fb93f8ca4ad694fb82678c54a78d59c991040a5d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rainhuang0220/whereToken/releases/download/v0.7.23/wheretoken_linux_arm64.tar.gz"
      sha256 "10fb446cf507a2577b0f02b98b68c34b564b8421b3472977fee202cec2c3bf57"
    end
    on_intel do
      url "https://github.com/rainhuang0220/whereToken/releases/download/v0.7.23/wheretoken_linux_amd64.tar.gz"
      sha256 "fb9765296f351b8e8753848ccdbd4777b2229188ddc86c360ab2482bf919a819"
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
