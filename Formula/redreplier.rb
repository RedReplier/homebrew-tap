class Redreplier < Formula
  desc "Monitor Reddit, Hacker News, X and Bluesky for keywords from your terminal"
  homepage "https://redreplier.com"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/RedReplier/redreplier-cli/releases/download/v0.4.0/redreplier_0.4.0_darwin_arm64.tar.gz"
      sha256 "27242ef1a43171aff8787aff393acfba43c4346d953b225c9840f798de18ccd2"
    end
    on_intel do
      url "https://github.com/RedReplier/redreplier-cli/releases/download/v0.4.0/redreplier_0.4.0_darwin_x64.tar.gz"
      sha256 "fe3d9b2177e83d1bc07a4a966f947b85821719d4da24d2250fde94222e4082ca"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/RedReplier/redreplier-cli/releases/download/v0.4.0/redreplier_0.4.0_linux_arm64.tar.gz"
      sha256 "7d1d3e87d49061aac17e9773b056da772d75fd6d50a9d63ca65ba04aab1a0408"
    end
    on_intel do
      url "https://github.com/RedReplier/redreplier-cli/releases/download/v0.4.0/redreplier_0.4.0_linux_x64.tar.gz"
      sha256 "add02904f1ebb2cca383309dcfd34dab50d3f8124bdde0aa923fd7dc1e3303e2"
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
