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
      url "https://github.com/jhzhang09/gocompare/releases/download/v1.3.2/gocompare-cli_1.3.2_darwin_arm64.tar.gz"
      sha256 "bfde94ccf5ddf4d472c2595f96349dd5414846ff61c69f5e55c9f85d704288a6"
    else
      url "https://github.com/jhzhang09/gocompare/releases/download/v1.3.2/gocompare-cli_1.3.2_darwin_amd64.tar.gz"
      sha256 "a3b13d95c6d282299c3c715c7822355cb27626a4d1e0f4cd7a493e92aa516834"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/jhzhang09/gocompare/releases/download/v1.3.2/gocompare-cli_1.3.2_linux_arm64.tar.gz"
      sha256 "3f4ba2688bcedcbf711a5df9ba892a9163995f87f574255b528e51bb8c0e82a5"
    else
      url "https://github.com/jhzhang09/gocompare/releases/download/v1.3.2/gocompare-cli_1.3.2_linux_amd64.tar.gz"
      sha256 "b22023e3a5ede2876c3b5ec565e4ad5d73aa8af95ed5150ed27510dcde8d05c1"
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
