class Gdmon < Formula
  desc "Fast, lightweight Google Drive sync CLI with ignore rules and multiple accounts"
  homepage "https://github.com/aslamanver/gdmon"
  version "0.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/aslamanver/gdmon/releases/download/v#{version}/gdmon-macos-arm64"
      sha256 "0399b9663d21575a4094f9bab895a7a7b446e52d119193844ddec55af5296c65"
    end
    on_intel do
      url "https://github.com/aslamanver/gdmon/releases/download/v#{version}/gdmon-macos-x64"
      sha256 "7f2e8c68fc879325bea914ef1015726dab58bb544b94a226fd9a3272769604f7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/aslamanver/gdmon/releases/download/v#{version}/gdmon-linux-arm64"
      sha256 "7c5d79742397018a15082c9f8ee0f0338bb8342cb044f61c4b1f8f5ba2f78cac"
    end
    on_intel do
      url "https://github.com/aslamanver/gdmon/releases/download/v#{version}/gdmon-linux-x64"
      sha256 "6bb10f3a00521f225754467dfd5bed631bd1b9c7413370df2f36606db52f6a0f"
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
