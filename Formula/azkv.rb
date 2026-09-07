class Azkv < Formula
  desc "Terminal UI for managing Azure Key Vaults"
  homepage "https://github.com/musukvl/azkv"
  version "1.2.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/musukvl/azkv/releases/download/v1.2.5/azkv-1.2.5-osx-arm64.tar.gz"
      sha256 "6811ed53b70178a1c5438c956161a5135f7bc5d5d64692611e2e375754439688"
    end
    on_intel do
      url "https://github.com/musukvl/azkv/releases/download/v1.2.5/azkv-1.2.5-osx-x64.tar.gz"
      sha256 "3e3d3f70909c33e85f9d304e422bbe722d595b85562f9eb53947f09683e63e97"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/musukvl/azkv/releases/download/v1.2.5/azkv-1.2.5-linux-x64.tar.gz"
      sha256 "f51b979bdf643ce4dfb4c3805b2282ea108619efdcf94246476fb2dc3f352e92"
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
