class Azkv < Formula
  desc "Terminal UI for managing Azure Key Vaults"
  homepage "https://github.com/musukvl/azkv"
  version "1.2.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/musukvl/azkv/releases/download/v1.2.3/azkv-1.2.3-osx-arm64.tar.gz"
      sha256 "36564881bd096b84183040775fd43705b567a0441028343fed6c67d9018cc610"
    end
    on_intel do
      url "https://github.com/musukvl/azkv/releases/download/v1.2.3/azkv-1.2.3-osx-x64.tar.gz"
      sha256 "eab583d9df7b3d7a454b879d07fd04f5f45d2727bf573b34e01f4df6ac207d73"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/musukvl/azkv/releases/download/v1.2.3/azkv-1.2.3-linux-x64.tar.gz"
      sha256 "ef072b42a2684376d2586d517ab772474fc7aa3c25647e43bef0bb1040399a97"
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
