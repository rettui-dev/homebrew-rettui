class Rettui < Formula
  desc "Reticulum client for the terminal and the browser"
  homepage "https://github.com/rettui-dev/rettui"
  version "2.2.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/rettui-dev/rettui/releases/download/v2.2.0/rettui-v2.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "bf581834599c9f4731488dea2e0fd36fc30e8fb6b214c7db9d42dfc1cac42a3b"
    end
    on_intel do
      url "https://github.com/rettui-dev/rettui/releases/download/v2.2.0/rettui-v2.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "e59d1567ee190ab8939c67fb499a5c680bac9bf86178d17f584ed518584ed246"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rettui-dev/rettui/releases/download/v2.2.0/rettui-v2.2.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7ca1890d95cdf77c87c3d51ddd7c4c409679bf62ed83ec54512835a282074c99"
    end
    on_intel do
      url "https://github.com/rettui-dev/rettui/releases/download/v2.2.0/rettui-v2.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5bc3f2c90e4af29af9b5c7f444f40838ac086ef8f26c01dcc8b5f7d4bdb1ef29"
    end
  end

  def install
    bin.install "rettui"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rettui --version")
  end
end
