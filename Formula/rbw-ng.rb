class RbwNg < Formula
  desc "Unofficial Bitwarden CLI, a maintained continuation of rbw"
  homepage "https://github.com/TimotheFCN/rbw-ng"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/TimotheFCN/rbw-ng/releases/download/1.24.0/rbw-ng-1.24.0-aarch64-apple-darwin.tar.gz"
      sha256 "ddc31573b8a286249cb0ff3ca7637eb527e7bf26c30f7d7c6e4d5abaf7234519"
    end
    on_intel do
      url "https://github.com/TimotheFCN/rbw-ng/releases/download/1.24.0/rbw-ng-1.24.0-x86_64-apple-darwin.tar.gz"
      sha256 "82bf8c80a9ddae176aa1affcd70e1049dd110a20fa0f557611545239aac2b3bd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/TimotheFCN/rbw-ng/releases/download/1.24.0/rbw-ng-1.24.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "4b00cd447a08b8a928adbbee68264325072860b478d2126a9ed23f87858e32c8"
    end
    on_intel do
      url "https://github.com/TimotheFCN/rbw-ng/releases/download/1.24.0/rbw-ng-1.24.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "af2cb5c8616b9783643c97ec37a2936857cc10a880dea6ab3c5731962523a66b"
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
