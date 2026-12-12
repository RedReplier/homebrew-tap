class Redreplier < Formula
  desc "Monitor Reddit, Hacker News, X and Bluesky for keywords from your terminal"
  homepage "https://redreplier.com"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/RedReplier/redreplier-cli/releases/download/v0.4.1/redreplier_0.4.1_darwin_arm64.tar.gz"
      sha256 "621938aa96a01fa78872b546826f986ebe16e4a6195a5b37998ec6d95037e0c7"
    end
    on_intel do
      url "https://github.com/RedReplier/redreplier-cli/releases/download/v0.4.1/redreplier_0.4.1_darwin_x64.tar.gz"
      sha256 "43c107adf24634c192ba1d9adf6c97b4a40fc34e72308d5aa31e4dcc9700215e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/RedReplier/redreplier-cli/releases/download/v0.4.1/redreplier_0.4.1_linux_arm64.tar.gz"
      sha256 "bbb2fa06f467cb0a61c8c9185d74fcaba1535207f8603fc37106b9cae22bd7d7"
    end
    on_intel do
      url "https://github.com/RedReplier/redreplier-cli/releases/download/v0.4.1/redreplier_0.4.1_linux_x64.tar.gz"
      sha256 "09327d562b635585b0a466b67152ba8fd7075e7504e8a8d112943ee0c4d08784"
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
