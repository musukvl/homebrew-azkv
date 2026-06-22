class Azkv < Formula
  desc "Terminal UI for managing Azure Key Vaults"
  homepage "https://github.com/musukvl/azkv"
  version "1.2.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/musukvl/azkv/releases/download/v1.2.4/azkv-1.2.4-osx-arm64.tar.gz"
      sha256 "da1e42142df91924529f288c9e1cd3ca4790121edb75cf7dbb68b752afab03ff"
    end
    on_intel do
      url "https://github.com/musukvl/azkv/releases/download/v1.2.4/azkv-1.2.4-osx-x64.tar.gz"
      sha256 "8c9957f9af338f91e3dd50a558ca8a1d66c9c3e5d4a0303fee34ec997ba903a5"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/musukvl/azkv/releases/download/v1.2.4/azkv-1.2.4-linux-x64.tar.gz"
      sha256 "29eae28296f6e356060895a22cb9f867f98110ab9682f150834c174becd385cf"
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
