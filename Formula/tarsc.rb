class Tarsc < Formula
  desc "IDL compiler for the Tars RPC framework"
  homepage "https://github.com/TarsCloud/protoc"
  version "1.1.7"
  license "BSD-3-Clause"

  on_macos do
    on_arm do
      url "https://github.com/TarsCloud/protoc/releases/download/v1.1.7/tarsc-v1.1.7-darwin-arm64.zip"
      sha256 "857cab8e1abca030ca8a3a61fe4efc64def4fdf4408813bb426cbbe0307dd98a"
    end
    on_intel do
      url "https://github.com/TarsCloud/protoc/releases/download/v1.1.7/tarsc-v1.1.7-darwin-amd64.zip"
      sha256 "1ab8e5a791493bf93d849f9b6c3e3a06d7093b237b1375c112e261009d84a9b9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/TarsCloud/protoc/releases/download/v1.1.7/tarsc-v1.1.7-linux-arm64.zip"
      sha256 "ab7c658aba896a25e478026aa54f645e04cde8f82685428c948d28f75bc31182"
    end
    on_intel do
      url "https://github.com/TarsCloud/protoc/releases/download/v1.1.7/tarsc-v1.1.7-linux-amd64.zip"
      sha256 "57a858d85205a256b3fdc3caaee9185e993fddb203a3862b66fac94814d80d6d"
    end
  end

  def install
    bin.install "tarsc"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tarsc --version")
  end
end
