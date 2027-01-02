class Gdmon < Formula
  desc "Fast, lightweight Google Drive sync CLI with ignore rules and multiple accounts"
  homepage "https://github.com/aslamanver/gdmon"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/aslamanver/gdmon/releases/download/v#{version}/gdmon-macos-arm64.tar.gz"
      sha256 "a325b82b678238eeeb1305d10d4356b76c5b4ea31e725ad3c054fee64e2258a5"
    end
    on_intel do
      url "https://github.com/aslamanver/gdmon/releases/download/v#{version}/gdmon-macos-x64.tar.gz"
      sha256 "d8ca14d2737862428c2f738851f2c1fd32476c07263f61da08173c7276855448"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/aslamanver/gdmon/releases/download/v#{version}/gdmon-linux-arm64"
      sha256 "0e1b7f7a3beae01bc9063a709659209b680826f10fe393ff17f017b5202e5b54"
    end
    on_intel do
      url "https://github.com/aslamanver/gdmon/releases/download/v#{version}/gdmon-linux-x64"
      sha256 "8c4219bc9cfb62ffa4a106c7ba57ed943bcc47ed1f40257b2f08b7db4b3fd374"
    end
  end

  def install
    if OS.mac?
      # Homebrew unpacks the archive and goes into the only folder in it, the app.
      (prefix/"GDMon.app").install "Contents"
      bin.install_symlink prefix/"GDMon.app/Contents/MacOS/gdmon"
    else
      bin.install Dir["gdmon-*"].first => "gdmon"
    end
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
