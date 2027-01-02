class Gdmon < Formula
  desc "Fast, lightweight Google Drive sync CLI with ignore rules and multiple accounts"
  homepage "https://github.com/aslamanver/gdmon"
  version "0.1.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/aslamanver/gdmon/releases/download/v#{version}/gdmon-macos-arm64.tar.gz"
      sha256 "2ebe69169b4845aa5bbd657fc3344a40d4d95afdded0cea83f78035b363767f5"
    end
    on_intel do
      url "https://github.com/aslamanver/gdmon/releases/download/v#{version}/gdmon-macos-x64.tar.gz"
      sha256 "4477c9d4eadc4bcd74b87109148f22f40a7099a22bb6ab008f0aa7f6cb2edd77"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/aslamanver/gdmon/releases/download/v#{version}/gdmon-linux-arm64"
      sha256 "3b4e8e838d96068369d2efd33cc86f5d49ff07038a0ea5260f5d222d926c2d22"
    end
    on_intel do
      url "https://github.com/aslamanver/gdmon/releases/download/v#{version}/gdmon-linux-x64"
      sha256 "4fda3a6919f31ebeced6afe760837b52c7d257dd219e24d5d550a8f47989b68e"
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
