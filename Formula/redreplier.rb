class Redreplier < Formula
  desc "Monitor Reddit, Hacker News, X and Bluesky for keywords from your terminal"
  homepage "https://redreplier.com"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/RedReplier/redreplier-cli/releases/download/v0.2.0/redreplier_0.2.0_darwin_arm64.tar.gz"
      sha256 "7dba010c487e59803e0786c87a6f131303af5fc110ab6716615f9068b0a2ccd3"
    end
    on_intel do
      url "https://github.com/RedReplier/redreplier-cli/releases/download/v0.2.0/redreplier_0.2.0_darwin_x64.tar.gz"
      sha256 "e75febc404c52a04066ca702e6fccc4ee365d0b5e6d9f62c334955b501053ef5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/RedReplier/redreplier-cli/releases/download/v0.2.0/redreplier_0.2.0_linux_arm64.tar.gz"
      sha256 "24e2d7862305f5adaf9cced9fb18657fd63d50512a61480e1a84c68f74a20e19"
    end
    on_intel do
      url "https://github.com/RedReplier/redreplier-cli/releases/download/v0.2.0/redreplier_0.2.0_linux_x64.tar.gz"
      sha256 "d70e0da3a05c86f6c303ffa4105b0f3b608a66573bc6dc63e5bd80efba1e268b"
    end
  end

  def install
    bin.install "redreplier"
    bin.install_symlink bin/"redreplier" => "rr"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/redreplier --version")
    assert_match "redreplier", shell_output("#{bin}/rr --help")
  end
end
