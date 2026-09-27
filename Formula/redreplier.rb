class Redreplier < Formula
  desc "Monitor Reddit, Hacker News, X and Bluesky for keywords from your terminal"
  homepage "https://redreplier.com"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/RedReplier/redreplier-cli/releases/download/v0.3.0/redreplier_0.3.0_darwin_arm64.tar.gz"
      sha256 "c2cc3b64cf30ac9001463242165a3c78ee85166a6abd3d32198eb3db3ff93bf2"
    end
    on_intel do
      url "https://github.com/RedReplier/redreplier-cli/releases/download/v0.3.0/redreplier_0.3.0_darwin_x64.tar.gz"
      sha256 "104b53ee11d17fd42cf7c38a372bfc52dff19149ea6d6cd9ae11b2b54621c109"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/RedReplier/redreplier-cli/releases/download/v0.3.0/redreplier_0.3.0_linux_arm64.tar.gz"
      sha256 "66f9c0c91a3b56c03faaa54b9390259cb48d312e8d5d814aeb410a04f440bf6c"
    end
    on_intel do
      url "https://github.com/RedReplier/redreplier-cli/releases/download/v0.3.0/redreplier_0.3.0_linux_x64.tar.gz"
      sha256 "03fbef3f641851929f49447461b8b73159ff90a991479f6eb53332d9ad04371e"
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
