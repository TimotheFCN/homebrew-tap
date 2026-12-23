class RbwNg < Formula
  desc "Unofficial Bitwarden CLI, a maintained continuation of rbw"
  homepage "https://github.com/TimotheFCN/rbw-ng"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/TimotheFCN/rbw-ng/releases/download/1.23.0/rbw-ng-1.23.0-aarch64-apple-darwin.tar.gz"
      sha256 "1b3af351da12893a1717460eb454a4c9d82bd72c1a5131c4dc819b8e5975139a"
    end
    on_intel do
      url "https://github.com/TimotheFCN/rbw-ng/releases/download/1.23.0/rbw-ng-1.23.0-x86_64-apple-darwin.tar.gz"
      sha256 "08b2cccd7a6ec20a5d45c60a7dea0837614daec3cf2ddd6ecd8db82f1fcd5f12"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/TimotheFCN/rbw-ng/releases/download/1.23.0/rbw-ng-1.23.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "7ea76c5b7d937e80f5214b66dfc5f7d218f6117e28bfc32ca580d74c90b42a32"
    end
    on_intel do
      url "https://github.com/TimotheFCN/rbw-ng/releases/download/1.23.0/rbw-ng-1.23.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d745e2615019d16f3c737dea973ec8cb39fbdf2d57103ce4c6fe9575b8a526a8"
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
