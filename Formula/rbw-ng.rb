class RbwNg < Formula
  desc "Unofficial Bitwarden CLI, a maintained continuation of rbw"
  homepage "https://github.com/TimotheFCN/rbw-ng"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/TimotheFCN/rbw-ng/releases/download/1.22.1/rbw-ng-1.22.1-aarch64-apple-darwin.tar.gz"
      sha256 "74d40da70656e4a4994e6814dd78022569346d0959238335430468311266516a"
    end
    on_intel do
      url "https://github.com/TimotheFCN/rbw-ng/releases/download/1.22.1/rbw-ng-1.22.1-x86_64-apple-darwin.tar.gz"
      sha256 "8f42623a6dc9dd49e6cd2b1565ff605df30cafb3974b65efeaeb5b37e31134c5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/TimotheFCN/rbw-ng/releases/download/1.22.1/rbw-ng-1.22.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "746d97a334b03ff944ce01c7f65ae04deaa4f8c28ef91254027291b8445aa277"
    end
    on_intel do
      url "https://github.com/TimotheFCN/rbw-ng/releases/download/1.22.1/rbw-ng-1.22.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6b4c0e8f2bdf4c9b92cb16921951f1f01e6bad836bcecd146476b56c0132bcb2"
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
