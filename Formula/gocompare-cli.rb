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
      url "https://github.com/jhzhang09/gocompare/releases/download/v1.3.1/gocompare-cli_1.3.1_darwin_arm64.tar.gz"
      sha256 "61d10098075e1d1593e69f1a1c9343deee8e29f8c39d5e8410779d5db9a6f358"
    else
      url "https://github.com/jhzhang09/gocompare/releases/download/v1.3.1/gocompare-cli_1.3.1_darwin_amd64.tar.gz"
      sha256 "b47c7f38e239f908857e377e116ae9ae18b602e3d1a4d11b4b51b9cf11567cbf"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/jhzhang09/gocompare/releases/download/v1.3.1/gocompare-cli_1.3.1_linux_arm64.tar.gz"
      sha256 "496e378f46129288e6f9d56015aa8abb19da5a073c76e9f3f3b00af1dc1d4839"
    else
      url "https://github.com/jhzhang09/gocompare/releases/download/v1.3.1/gocompare-cli_1.3.1_linux_amd64.tar.gz"
      sha256 "a0ad8b0963ff2a38b66ffc6fcdc549cd8b34c957796eabf4407da158824265d5"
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
