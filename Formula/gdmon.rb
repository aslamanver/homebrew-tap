class Gdmon < Formula
  desc "Fast, lightweight Google Drive sync CLI with ignore rules and multiple accounts"
  homepage "https://github.com/aslamanver/gdmon"
  version "0.1.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/aslamanver/gdmon/releases/download/v#{version}/gdmon-macos-arm64"
      sha256 "d433ff9aba7149b686b3d92991099f460b3090ec4201d8e8c11aeffffff652e6"
    end
    on_intel do
      url "https://github.com/aslamanver/gdmon/releases/download/v#{version}/gdmon-macos-x64"
      sha256 "bda40d5a3c4211d9df3891af477e144eb41d8af74131851aaaf7439c54e7ea33"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/aslamanver/gdmon/releases/download/v#{version}/gdmon-linux-arm64"
      sha256 "b5a4fc69c96294118f0409386ce3d9fafef79c88d22d59cca553a53810802259"
    end
    on_intel do
      url "https://github.com/aslamanver/gdmon/releases/download/v#{version}/gdmon-linux-x64"
      sha256 "850aae98c7442ec87f7314d367f5560cb1667554f295437456cd841e362f84c7"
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
