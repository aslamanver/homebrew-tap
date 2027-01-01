class Gdmon < Formula
  desc "Fast, lightweight Google Drive sync CLI with ignore rules and multiple accounts"
  homepage "https://github.com/aslamanver/gdmon"
  version "0.1.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/aslamanver/gdmon/releases/download/v#{version}/gdmon-macos-arm64"
      sha256 "7331cbdba17900238e846ac6bf2b643c7cb7c7d2d829733d42025b5c8dd967b1"
    end
    on_intel do
      url "https://github.com/aslamanver/gdmon/releases/download/v#{version}/gdmon-macos-x64"
      sha256 "15c3d50bfaa03caa600be91b754cf50d4cd4fd0ff4375475d75e2eccc1da872b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/aslamanver/gdmon/releases/download/v#{version}/gdmon-linux-arm64"
      sha256 "06fa0b88d85f888eba62b989b2f5b7a3e44db5e9664a39111a66b77a20831c5d"
    end
    on_intel do
      url "https://github.com/aslamanver/gdmon/releases/download/v#{version}/gdmon-linux-x64"
      sha256 "dfffeec48b1a8c4bb43be3ac841e162d626ece05d430c25bac86b3f9b596c0cc"
    end
  end

  def install
    bin.install Dir["gdmon-*"].first => "gdmon"
  end

  def caveats
    <<~EOS
      To start, go to the folder you want to sync and run:
        gdmon --setup

      To uninstall, first remove your sign-ins and history, then the program:
        gdmon --uninstall
        brew uninstall gdmon
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gdmon --version")
  end
end
