class Rettui < Formula
  desc "Reticulum client for the terminal and the browser"
  homepage "https://github.com/rettui-dev/rettui"
  version "2.3.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/rettui-dev/rettui/releases/download/v2.3.0/rettui-v2.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "5dcd1329e9512365aad2542ff50e329297fdd93e0f89d3004cb48b9b808b0985"
    end
    on_intel do
      url "https://github.com/rettui-dev/rettui/releases/download/v2.3.0/rettui-v2.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "dfef570f42bedeba9fb4b92837cbb2d2dd67be235570a702665f1cafbbd3393a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rettui-dev/rettui/releases/download/v2.3.0/rettui-v2.3.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c0ed397ca38e4275f01d611d2deb3e3b89be456fdd8b4df4dc3af4f6fb9da9fc"
    end
    on_intel do
      url "https://github.com/rettui-dev/rettui/releases/download/v2.3.0/rettui-v2.3.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1203f30f9190916066fcbe8521d24f96c0f28ca0036e555da9f1dcbf50270933"
    end
  end

  def install
    bin.install "rettui"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rettui --version")
  end
end
