class Rettui < Formula
  desc "Reticulum client for the terminal and the browser"
  homepage "https://github.com/zevaryx/rettui"
  version "1.10.0"
  license "AGPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/zevaryx/rettui/releases/download/v1.10.0/rettui-v1.10.0-aarch64-apple-darwin.tar.gz"
      sha256 "9c387d8e27857b25eae3e2be158fd2a28764d70adfe90eef760fb8d56c66efc9"
    end
    on_intel do
      url "https://github.com/zevaryx/rettui/releases/download/v1.10.0/rettui-v1.10.0-x86_64-apple-darwin.tar.gz"
      sha256 "e9a36dad614ad199db2f22b59c199ed42d729228226576419dbd444209ba1766"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zevaryx/rettui/releases/download/v1.10.0/rettui-v1.10.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "67ce4e3817d36d4f180148eab5810b8d58840258998cfadd4b29aae04afe6f59"
    end
    on_intel do
      url "https://github.com/zevaryx/rettui/releases/download/v1.10.0/rettui-v1.10.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a9f7d1429c2ef6c8b7c7d40d6b522058846870c80fb76bfa4d9e6b63bad3050d"
    end
  end

  def install
    bin.install "rettui"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rettui --version")
  end
end
