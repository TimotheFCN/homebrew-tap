class RbwNg < Formula
  desc "Unofficial Bitwarden CLI, a maintained continuation of rbw"
  homepage "https://github.com/TimotheFCN/rbw-ng"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/TimotheFCN/rbw-ng/releases/download/1.21.0/rbw-ng-1.21.0-aarch64-apple-darwin.tar.gz"
      sha256 "8555e367c3654498a10bf9f3fb68e6f62fb8d64037d6ed399422bd93ca9d6cb3"
    end
    on_intel do
      url "https://github.com/TimotheFCN/rbw-ng/releases/download/1.21.0/rbw-ng-1.21.0-x86_64-apple-darwin.tar.gz"
      sha256 "2af52d1f3ad79ba351a79028ca918658c77427c61928859a7076c8a2da610b8b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/TimotheFCN/rbw-ng/releases/download/1.21.0/rbw-ng-1.21.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "7bb5865eddaba1f66eb7e3d665cbdfea5dd0f013e2995b0cf4798b0f63899466"
    end
    on_intel do
      url "https://github.com/TimotheFCN/rbw-ng/releases/download/1.21.0/rbw-ng-1.21.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8baf6f77fa37bca080e0ffa24fb347c10fc19c5a04b53281d1a9598b31551d18"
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
