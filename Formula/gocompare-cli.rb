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
      url "https://github.com/jhzhang09/gocompare/releases/download/v1.3.0/gocompare-cli_1.3.0_darwin_arm64.tar.gz"
      sha256 "7a88861c06718dac380324bea6157d31d8fa5a52b62f300e42266e554ee5ae0d"
    else
      url "https://github.com/jhzhang09/gocompare/releases/download/v1.3.0/gocompare-cli_1.3.0_darwin_amd64.tar.gz"
      sha256 "0cbec347a1dee933ca5b4f81567916b20976f72fcc0939ab3fca146f5f46c03c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/jhzhang09/gocompare/releases/download/v1.3.0/gocompare-cli_1.3.0_linux_arm64.tar.gz"
      sha256 "236867126d65992b231a85323090e275c6694cc9045f637f4a8b8f5fc04af2ff"
    else
      url "https://github.com/jhzhang09/gocompare/releases/download/v1.3.0/gocompare-cli_1.3.0_linux_amd64.tar.gz"
      sha256 "1d19ad53296430f599a4d65312139a63c00d0c867b1c1d0721fb34e836b9f32d"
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
