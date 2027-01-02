class Gdmon < Formula
  desc "Fast, lightweight Google Drive sync CLI with ignore rules and multiple accounts"
  homepage "https://github.com/aslamanver/gdmon"
  version "0.2.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/aslamanver/gdmon/releases/download/v#{version}/gdmon-macos-arm64.tar.gz"
      sha256 "21238109f4bd219440a318f4ee3c31d078dc6ecb726ba36a132fb9e8b520f374"
    end
    on_intel do
      url "https://github.com/aslamanver/gdmon/releases/download/v#{version}/gdmon-macos-x64.tar.gz"
      sha256 "891dbba30beb2279f503c4ee9996be302a5a416ea785fa76ecac5d2e8df71e37"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/aslamanver/gdmon/releases/download/v#{version}/gdmon-linux-arm64"
      sha256 "d0cea1125e77b424d0fa77dc43985a6faa49170a7424d734c7f030694972adf8"
    end
    on_intel do
      url "https://github.com/aslamanver/gdmon/releases/download/v#{version}/gdmon-linux-x64"
      sha256 "78a4044f58667c6130c090efa7986c7aac070727b6e3f9e560260b2326ec2a53"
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
