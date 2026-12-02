class Rettui < Formula
  desc "Reticulum client for the terminal and the browser"
  homepage "https://github.com/rettui-dev/rettui"
  version "2.1.1"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/rettui-dev/rettui/releases/download/v2.1.1/rettui-v2.1.1-aarch64-apple-darwin.tar.gz"
      sha256 "2048a6a19d803d1eaed551835350bb38bf2e182ea3fca6fc9f4de098e5b18b66"
    end
    on_intel do
      url "https://github.com/rettui-dev/rettui/releases/download/v2.1.1/rettui-v2.1.1-x86_64-apple-darwin.tar.gz"
      sha256 "406b62e27863d6f15a277a14be2351356afcd6af7d8d81e9547d6879aa2b0be0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rettui-dev/rettui/releases/download/v2.1.1/rettui-v2.1.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "31881ee197d5ace49c414620f6344d3c0fb890a36169e115589ad8581d930a2f"
    end
    on_intel do
      url "https://github.com/rettui-dev/rettui/releases/download/v2.1.1/rettui-v2.1.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ee288ffbd13d30aa6efbad351d04701d136a36cbab8fc08de668d5edd8538986"
    end
  end

  def install
    bin.install "rettui"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rettui --version")
  end
end
