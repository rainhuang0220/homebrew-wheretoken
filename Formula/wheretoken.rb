class Wheretoken < Formula
  desc "Local coding-agent token usage as a character table"
  homepage "https://github.com/rainhuang0220/whereToken"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rainhuang0220/whereToken/releases/download/v0.7.21/wheretoken_darwin_arm64.tar.gz"
      sha256 "e8681096cd8e6d255920029d1210272987aab1ea09f0ee54af30cabc0e5f6b38"
    end
    on_intel do
      url "https://github.com/rainhuang0220/whereToken/releases/download/v0.7.21/wheretoken_darwin_amd64.tar.gz"
      sha256 "5bb83fe241496f538b31aeac6928f76fc5c08f8e350977576d2e75e74caff21e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rainhuang0220/whereToken/releases/download/v0.7.21/wheretoken_linux_arm64.tar.gz"
      sha256 "42943e5302941f45e7bc35963e1140340ee775a5a6726a577ac6318be5fa8a95"
    end
    on_intel do
      url "https://github.com/rainhuang0220/whereToken/releases/download/v0.7.21/wheretoken_linux_amd64.tar.gz"
      sha256 "103fff2121625cfd6fdf95373deb0a0811e82cee22fdaabecf5527ffb2af551d"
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
