class Tarsc < Formula
  desc "IDL compiler for the Tars RPC framework"
  homepage "https://github.com/TarsCloud/protoc"
  version "1.1.1"
  license "BSD-3-Clause"

  on_macos do
    on_arm do
      url "https://github.com/TarsCloud/protoc/releases/download/v1.1.1/tarsc-v1.1.1-darwin-arm64.zip"
      sha256 "6c7440217247a0726ea218d97f3adf686807c59980a99e88f1c77f3bcca7f483"
    end
    on_intel do
      url "https://github.com/TarsCloud/protoc/releases/download/v1.1.1/tarsc-v1.1.1-darwin-amd64.zip"
      sha256 "8a93303732e8c9328dfd290dd60397927e1822aa2433d614a90383d7b9886602"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/TarsCloud/protoc/releases/download/v1.1.1/tarsc-v1.1.1-linux-arm64.zip"
      sha256 "c947374460e061add9727ac1d651a4d17e397e3153ed34b5fdef6b95659899ba"
    end
    on_intel do
      url "https://github.com/TarsCloud/protoc/releases/download/v1.1.1/tarsc-v1.1.1-linux-amd64.zip"
      sha256 "2636487990d00d0b6425872deec59f83fe82168d44405e89e00bc23d2285b3c4"
    end
  end

  def install
    bin.install "tarsc"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tarsc --version")
  end
end
