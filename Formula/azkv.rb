class Azkv < Formula
  desc "Terminal UI for managing Azure Key Vaults"
  homepage "https://github.com/musukvl/azkv"
  version "1.2.6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/musukvl/azkv/releases/download/v1.2.6/azkv-1.2.6-osx-arm64.tar.gz"
      sha256 "a72a26b85ca9700e8ae6b883f31b072bc514dcceefdcb4a469f9fb072989d280"
    end
    on_intel do
      url "https://github.com/musukvl/azkv/releases/download/v1.2.6/azkv-1.2.6-osx-x64.tar.gz"
      sha256 "e9431494c61fe33c7fe46f5a57901107907fc5d26ee6d5a9fbbba8f02b7ee451"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/musukvl/azkv/releases/download/v1.2.6/azkv-1.2.6-linux-x64.tar.gz"
      sha256 "e946d5892848bd040499f86861cc1ef86b7115b48659c767e867afc01d77cb1f"
    end
  end

  def install
    bin.install "azkv"
  end

  def caveats
    <<~EOS
      azkv requires the Azure CLI (az), logged in with `az login`:
        brew install --cask azure-cli
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/azkv --version")
  end
end
