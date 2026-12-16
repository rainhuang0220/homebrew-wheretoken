class Wheretoken < Formula
  desc "Local coding-agent token usage as a character table"
  homepage "https://github.com/rainhuang0220/whereToken"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rainhuang0220/whereToken/releases/download/v0.7.22/wheretoken_darwin_arm64.tar.gz"
      sha256 "a89974c81c48fd83e95e35748bd936ac36108e3d6d53d62cbb5cbf8e882fd3b3"
    end
    on_intel do
      url "https://github.com/rainhuang0220/whereToken/releases/download/v0.7.22/wheretoken_darwin_amd64.tar.gz"
      sha256 "fea8c8fbb9f7873189d3b5db81c2358c74e8075504d878f402706974c3532539"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rainhuang0220/whereToken/releases/download/v0.7.22/wheretoken_linux_arm64.tar.gz"
      sha256 "ea611ddd34e4ff0c1edda1e8cc484ce0152f8b6707f184021a1a09d22d4070bc"
    end
    on_intel do
      url "https://github.com/rainhuang0220/whereToken/releases/download/v0.7.22/wheretoken_linux_amd64.tar.gz"
      sha256 "99f5ec8ce5d2f99018d6ed6b3c3f269eaae20873079b1ef2676430e4b6401c71"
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
