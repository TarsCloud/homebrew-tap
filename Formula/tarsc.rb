class Tarsc < Formula
  desc "IDL compiler for the Tars RPC framework"
  homepage "https://github.com/TarsCloud/protoc"
  version "1.1.3"
  license "BSD-3-Clause"

  on_macos do
    on_arm do
      url "https://github.com/TarsCloud/protoc/releases/download/v1.1.3/tarsc-v1.1.3-darwin-arm64.zip"
      sha256 "27eae67f2ac448c65efab1e96a6bd62567e79d2ac2ccd3c40a40e0376ba2a78e"
    end
    on_intel do
      url "https://github.com/TarsCloud/protoc/releases/download/v1.1.3/tarsc-v1.1.3-darwin-amd64.zip"
      sha256 "1f19fc06995a4b12b84b8bfc46922171a477e856e4c1c2578cebd005574f9b1b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/TarsCloud/protoc/releases/download/v1.1.3/tarsc-v1.1.3-linux-arm64.zip"
      sha256 "e2d4ebd92ca2e5b13ad8edd2d319c8977bcfcaf3606b066beb8538d7e22f1a62"
    end
    on_intel do
      url "https://github.com/TarsCloud/protoc/releases/download/v1.1.3/tarsc-v1.1.3-linux-amd64.zip"
      sha256 "f2ebe99a2164268b441659ee78a97ddb5bd0a9dd4d0fecab522216147621974c"
    end
  end

  def install
    bin.install "tarsc"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tarsc --version")
  end
end
