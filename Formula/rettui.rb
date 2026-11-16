class Rettui < Formula
  desc "Reticulum client for the terminal and the browser"
  homepage "https://github.com/zevaryx/rettui"
  version "2.0.0"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/zevaryx/rettui/releases/download/v2.0.0/rettui-v2.0.0-aarch64-apple-darwin.tar.gz"
      sha256 "49aef163fd2a14c1949bf6d1a27511c00d82058b6377e58e3a23662546c82759"
    end
    on_intel do
      url "https://github.com/zevaryx/rettui/releases/download/v2.0.0/rettui-v2.0.0-x86_64-apple-darwin.tar.gz"
      sha256 "b194db9698bf76ba4dbcded1518368fd7f37e67a73287b7caf4ffad4cd4fa353"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/zevaryx/rettui/releases/download/v2.0.0/rettui-v2.0.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e574998dc796c01a3b2ddf3acffcff4bafc0277f497f47f7c185a7f528081217"
    end
    on_intel do
      url "https://github.com/zevaryx/rettui/releases/download/v2.0.0/rettui-v2.0.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8f0c5b8f03942adbd093969796c54f8f2463578bd8c69d782a2142eef9cb0ef0"
    end
  end

  def install
    bin.install "rettui"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rettui --version")
  end
end
