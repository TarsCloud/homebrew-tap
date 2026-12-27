class Tarsc < Formula
  desc "IDL compiler for the Tars RPC framework"
  homepage "https://github.com/TarsCloud/protoc"
  version "1.1.5"
  license "BSD-3-Clause"

  on_macos do
    on_arm do
      url "https://github.com/TarsCloud/protoc/releases/download/v1.1.5/tarsc-v1.1.5-darwin-arm64.zip"
      sha256 "57a4883fb8145562b1e291af6823b627353b97491940c211fd3094ac938c90cb"
    end
    on_intel do
      url "https://github.com/TarsCloud/protoc/releases/download/v1.1.5/tarsc-v1.1.5-darwin-amd64.zip"
      sha256 "49e2740061c5a6aeeb73fd9959037232590659e21e02acb4e56bd1aee6b5ffa3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/TarsCloud/protoc/releases/download/v1.1.5/tarsc-v1.1.5-linux-arm64.zip"
      sha256 "ac39306fbe9d2710e8ce8df45f444c56dc8194d270e1b36896c22b1837af8057"
    end
    on_intel do
      url "https://github.com/TarsCloud/protoc/releases/download/v1.1.5/tarsc-v1.1.5-linux-amd64.zip"
      sha256 "d4c10c7473f3166cf9f102d4a93d3771635f11161d1a6345c4294a5f6d5fcfbb"
    end
  end

  def install
    bin.install "tarsc"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tarsc --version")
  end
end
