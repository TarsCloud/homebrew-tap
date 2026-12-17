class Tarsc < Formula
  desc "IDL compiler for the Tars RPC framework"
  homepage "https://github.com/TarsCloud/protoc"
  version "1.1.0"
  license "BSD-3-Clause"

  on_macos do
    on_arm do
      url "https://github.com/TarsCloud/protoc/releases/download/v1.1.0/tarsc-v1.1.0-darwin-arm64.zip"
      sha256 "6ddfb10c6f2b04481f846ef34c080bcede0b0f2addc9316a98c51c3541b73ae0"
    end
    on_intel do
      url "https://github.com/TarsCloud/protoc/releases/download/v1.1.0/tarsc-v1.1.0-darwin-amd64.zip"
      sha256 "a7c59d6304d5c4ef530f47bcf59d29226db32da5a7b05ec802eea1889981e12d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/TarsCloud/protoc/releases/download/v1.1.0/tarsc-v1.1.0-linux-arm64.zip"
      sha256 "88bc07015d313c8a76cf2b1a74f35f954bdd4ee9e921445423cbfc71956e00d4"
    end
    on_intel do
      url "https://github.com/TarsCloud/protoc/releases/download/v1.1.0/tarsc-v1.1.0-linux-amd64.zip"
      sha256 "e53e221a152c43d881852b914bf150c33524df54f0e7967266a18ae43bc3ab7a"
    end
  end

  def install
    bin.install "tarsc"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tarsc --version")
  end
end
