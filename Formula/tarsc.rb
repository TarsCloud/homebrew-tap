class Tarsc < Formula
  desc "IDL compiler for the Tars RPC framework"
  homepage "https://github.com/TarsCloud/protoc"
  version "1.1.4"
  license "BSD-3-Clause"

  on_macos do
    on_arm do
      url "https://github.com/TarsCloud/protoc/releases/download/v1.1.4/tarsc-v1.1.4-darwin-arm64.zip"
      sha256 "b52c1536548046819b2b48818d393545bcf6333a372e01ecd5da27a48031b9d2"
    end
    on_intel do
      url "https://github.com/TarsCloud/protoc/releases/download/v1.1.4/tarsc-v1.1.4-darwin-amd64.zip"
      sha256 "edac1748084e2c0732d54b08d6a5f23959a93c78d24872243e6d7ac295744def"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/TarsCloud/protoc/releases/download/v1.1.4/tarsc-v1.1.4-linux-arm64.zip"
      sha256 "2ae5d3c1f3698308233ff3ec8a1b068b39da3c5e89927cb96167a9a5c918d035"
    end
    on_intel do
      url "https://github.com/TarsCloud/protoc/releases/download/v1.1.4/tarsc-v1.1.4-linux-amd64.zip"
      sha256 "102947710e8a284dccae28b037f3a69580e22c7ba5508a5310de711f55bc87c6"
    end
  end

  def install
    bin.install "tarsc"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tarsc --version")
  end
end
