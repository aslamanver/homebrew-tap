class Gdmon < Formula
  desc "Fast, lightweight Google Drive sync CLI with ignore rules and multiple accounts"
  homepage "https://github.com/aslamanver/gdmon"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/aslamanver/gdmon/releases/download/v#{version}/gdmon-macos-arm64"
      sha256 "58ff5fd2d03acb59159de9b1796b209aa073a08c25669a94279e1a0353532634"
    end
    on_intel do
      url "https://github.com/aslamanver/gdmon/releases/download/v#{version}/gdmon-macos-x64"
      sha256 "359fb7491c06310847cb03f052373cd313fad745e5cfab5d799fda8259990b05"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/aslamanver/gdmon/releases/download/v#{version}/gdmon-linux-arm64"
      sha256 "5d7cd863baa271564c94fd332dae49d787653da7ff84ddeb8000f8374ea628be"
    end
    on_intel do
      url "https://github.com/aslamanver/gdmon/releases/download/v#{version}/gdmon-linux-x64"
      sha256 "80d3ff43324db1d4d26dbff7d2c2065b561a83417c1ad00ed63d054a52f4de90"
    end
  end

  def install
    bin.install Dir["gdmon-*"].first => "gdmon"
  end

  def caveats
    <<~EOS
      To start, go to the folder you want to sync and run:
        gdmon --setup

      Your sign-ins and settings are in ~/.gdmon. Homebrew does not remove them.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gdmon --version")
  end
end
