class Rettui < Formula
  desc "Reticulum client for the terminal and the browser"
  homepage "https://github.com/rettui-dev/rettui"
  version "2.1.2"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/rettui-dev/rettui/releases/download/v2.1.2/rettui-v2.1.2-aarch64-apple-darwin.tar.gz"
      sha256 "5f16c0ddcc5d74e5bd1de2bc701b77731b762962373c34d64a24eda620f0c223"
    end
    on_intel do
      url "https://github.com/rettui-dev/rettui/releases/download/v2.1.2/rettui-v2.1.2-x86_64-apple-darwin.tar.gz"
      sha256 "f2e157814d33936ae8f46137be19547466b67f4a8a14ba8731e0826ffbfad9b5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rettui-dev/rettui/releases/download/v2.1.2/rettui-v2.1.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "81ecaf5e0e6d867d060dc40983678bf32261df090bc770b92b3ab24807cce771"
    end
    on_intel do
      url "https://github.com/rettui-dev/rettui/releases/download/v2.1.2/rettui-v2.1.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6365c5adcfbfb0ed4b27c14a9de9e5c82fee2aca6def5c5b8c8fc43dcabe3382"
    end
  end

  def install
    bin.install "rettui"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rettui --version")
  end
end
