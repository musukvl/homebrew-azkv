class Azkv < Formula
  desc "Terminal UI for managing Azure Key Vaults"
  homepage "https://github.com/musukvl/azkv"
  version "1.2.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/musukvl/azkv/releases/download/v1.2.2/azkv-1.2.2-osx-arm64.tar.gz"
      sha256 "b75ce60bc0a990155d4257eae9205fa835ec1f4f7602ff42de2c3b3af4c0f5ca"
    end
    on_intel do
      url "https://github.com/musukvl/azkv/releases/download/v1.2.2/azkv-1.2.2-osx-x64.tar.gz"
      sha256 "0d7e57d44df4993a3a8372fdad66af7db709147e04904371d3142446da872601"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/musukvl/azkv/releases/download/v1.2.2/azkv-1.2.2-linux-x64.tar.gz"
      sha256 "a5480594c7eb21bd991f61c88d825697c5dbbde73e1fa2af5c7615b3c09a51e1"
    end
  end

  depends_on "azure-cli"

  def install
    bin.install "azkv"
  end

  test do
    assert_match "Azure Key Vault Manager", shell_output("#{bin}/azkv --help")
  end
end
