class Tarsc < Formula
  desc "IDL compiler for the Tars RPC framework"
  homepage "https://github.com/TarsCloud/protoc"
  version "1.1.2"
  license "BSD-3-Clause"

  on_macos do
    on_arm do
      url "https://github.com/TarsCloud/protoc/releases/download/v1.1.2/tarsc-v1.1.2-darwin-arm64.zip"
      sha256 "648eb946d221bb31bad0592cd9c1b7484988a1527c2b101dab2f7b1a4f83a515"
    end
    on_intel do
      url "https://github.com/TarsCloud/protoc/releases/download/v1.1.2/tarsc-v1.1.2-darwin-amd64.zip"
      sha256 "0761019cdc1f48d136573b3b16c19be942926d689bd1608282e5bbe697163255"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/TarsCloud/protoc/releases/download/v1.1.2/tarsc-v1.1.2-linux-arm64.zip"
      sha256 "99a97a74444d367d092991839eada44f67af9131620237941fadb19060001d5a"
    end
    on_intel do
      url "https://github.com/TarsCloud/protoc/releases/download/v1.1.2/tarsc-v1.1.2-linux-amd64.zip"
      sha256 "b3e9b0dd0a3c93df68c44154a58f1c8305413e5cfd3373e4f5db0529f738db81"
    end
  end

  def install
    bin.install "tarsc"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tarsc --version")
  end
end
