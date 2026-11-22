class Rettui < Formula
  desc "Reticulum client for the terminal and the browser"
  homepage "https://github.com/rettui-dev/rettui"
  version "2.1.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/rettui-dev/rettui/releases/download/v2.1.0/rettui-v2.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "c367c6691cc364b24bcc145bd9e2e654f2c4e5d701f7f1fe36c7f4ff74dd7554"
    end
    on_intel do
      url "https://github.com/rettui-dev/rettui/releases/download/v2.1.0/rettui-v2.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "ac82081470282b922402558b71fef6baa382e371f9db12d93a28fa419eb02677"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rettui-dev/rettui/releases/download/v2.1.0/rettui-v2.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "95575b41c94dea4d7d62d9d24bda31d820f9144d40574ccfd58c3a33f0e75f7f"
    end
    on_intel do
      url "https://github.com/rettui-dev/rettui/releases/download/v2.1.0/rettui-v2.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "36eab4e9dbd087c87538fb8c99eb4f3c059e134f01c8481d735d0be188ef114b"
    end
  end

  def install
    bin.install "rettui"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rettui --version")
  end
end
