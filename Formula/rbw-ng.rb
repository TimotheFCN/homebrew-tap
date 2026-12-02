class RbwNg < Formula
  desc "Unofficial Bitwarden CLI, a maintained continuation of rbw"
  homepage "https://github.com/TimotheFCN/rbw-ng"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/TimotheFCN/rbw-ng/releases/download/1.20.0/rbw-ng-1.20.0-aarch64-apple-darwin.tar.gz"
      sha256 "95cdebc85a723b09114ac6c78b217bd99c10c560785b74f60b021d5a2e57d9da"
    end
    on_intel do
      url "https://github.com/TimotheFCN/rbw-ng/releases/download/1.20.0/rbw-ng-1.20.0-x86_64-apple-darwin.tar.gz"
      sha256 "f2ca686aa26d985838a0e6a5b6d23d5fc1e353495aea39a8f4331ce1c1864c5f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/TimotheFCN/rbw-ng/releases/download/1.20.0/rbw-ng-1.20.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "cc46690c409c4d92b1152b8ed0ce0d88b8108c7ed27ace939f2d87b216ea4ac8"
    end
    on_intel do
      url "https://github.com/TimotheFCN/rbw-ng/releases/download/1.20.0/rbw-ng-1.20.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a9d9aacb4a8af8e93b7e53833a7be429270b9cf8b87bd9ade78097eb05d23307"
    end
  end

  conflicts_with "rbw", because: "both install the `rbw` and `rbw-agent` binaries"

  def install
    bin.install "rbw", "rbw-agent"
    bash_completion.install "completion/bash" => "rbw"
    zsh_completion.install "completion/zsh" => "_rbw"
    fish_completion.install "completion/fish" => "rbw.fish"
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
  end
end
