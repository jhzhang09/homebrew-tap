class GocompareCli < Formula
  desc "Command-line file and folder comparison, merge and sync"
  homepage "https://github.com/jhzhang09/gocompare"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/jhzhang09/gocompare/releases/download/v1.2.0/gocompare-cli_1.2.0_darwin_arm64.tar.gz"
      sha256 "65bf24545abf7f7118a3134602ac0d0918067e3875fd8a6b2c4e1ac57f4aaf35"
    else
      url "https://github.com/jhzhang09/gocompare/releases/download/v1.2.0/gocompare-cli_1.2.0_darwin_amd64.tar.gz"
      sha256 "95adc6b6d3bd78ed6331b90c2cf15c67669195fb595c6373ca06329b340921cb"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/jhzhang09/gocompare/releases/download/v1.2.0/gocompare-cli_1.2.0_linux_arm64.tar.gz"
      sha256 "352fa84e18c11f815878fa49747d3b0556b8a00ced2649c71845ff2f7f9b2aa2"
    else
      url "https://github.com/jhzhang09/gocompare/releases/download/v1.2.0/gocompare-cli_1.2.0_linux_amd64.tar.gz"
      sha256 "0558d956ee53fb8e4d542cb0fe0cf06d79519ed001954f00ab9f024e0a937438"
    end
  end

  def install
    bin.install "gocompare-cli"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gocompare-cli --version")
    (testpath/"a.txt").write "same\n"
    (testpath/"b.txt").write "same\n"
    system bin/"gocompare-cli", testpath/"a.txt", testpath/"b.txt"
  end
end
