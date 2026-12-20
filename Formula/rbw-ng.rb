class RbwNg < Formula
  desc "Unofficial Bitwarden CLI, a maintained continuation of rbw"
  homepage "https://github.com/TimotheFCN/rbw-ng"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/TimotheFCN/rbw-ng/releases/download/1.22.0/rbw-ng-1.22.0-aarch64-apple-darwin.tar.gz"
      sha256 "2cbb90da9710a1c7d697719e1e8b6e081e315ecd979bfa3ffefb8ca8c1816e90"
    end
    on_intel do
      url "https://github.com/TimotheFCN/rbw-ng/releases/download/1.22.0/rbw-ng-1.22.0-x86_64-apple-darwin.tar.gz"
      sha256 "0c64c6f57e505676849ea9752d436cb770d94ea8a22e7c4a13154561c9a7686e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/TimotheFCN/rbw-ng/releases/download/1.22.0/rbw-ng-1.22.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5d236481a89557002e76db46a2fc6f2a59bd9c27774a49b6a1ba09fd9b0c9164"
    end
    on_intel do
      url "https://github.com/TimotheFCN/rbw-ng/releases/download/1.22.0/rbw-ng-1.22.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "583a12c77510eede72e41338ede82013086638bd7eaf7b4a7296b58b14584111"
    end
  end

  conflicts_with "rbw", because: "both install the `rbw` and `rbw-agent` binaries"

  def install
    bin.install "rbw", "rbw-agent"
    bash_completion.install "completion/bash" => "rbw"
    zsh_completion.install "completion/zsh" => "_rbw"
    fish_completion.install "completion/fish" => "rbw.fish"
    man1.install Dir["man/man1/*.1"]
  end

  def caveats
    on_macos do
      <<~EOS
        rbw asks for your master password through pinentry. To use the macOS
        dialog, install pinentry-mac and select it:
          brew install pinentry-mac
          rbw config set pinentry pinentry-mac
      EOS
    end
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rbw --version")
    assert_path_exists man1/"rbw-agent.1"
  end
end
