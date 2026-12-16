class Tarsc < Formula
  desc "IDL compiler for the Tars RPC framework"
  homepage "https://github.com/TarsCloud/protoc"
  version "1.0.0"
  license "BSD-3-Clause"

  on_macos do
    on_arm do
      url "https://github.com/TarsCloud/protoc/releases/download/v1.0.0/tarsc-v1.0.0-darwin-arm64.zip"
      sha256 "4f72dd4e971d49e152dae1adbd19afd415a5613d61fa41566a77cfb19c6110fe"
    end
    on_intel do
      url "https://github.com/TarsCloud/protoc/releases/download/v1.0.0/tarsc-v1.0.0-darwin-amd64.zip"
      sha256 "c69e19fb2215ef91b76c7b54a272e0c58fbc76d57dda862b026ab96bf6ffdc6d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/TarsCloud/protoc/releases/download/v1.0.0/tarsc-v1.0.0-linux-arm64.zip"
      sha256 "7ec906a9706e1e203d33d639e2cd7a901e57ae5e39cc131de4c2a97ad4f09534"
    end
    on_intel do
      url "https://github.com/TarsCloud/protoc/releases/download/v1.0.0/tarsc-v1.0.0-linux-amd64.zip"
      sha256 "08e6804f4986494f8830fab831a329a11161a0c353ade0ceb9d90a81328225bd"
    end
  end

  def install
    bin.install "tarsc"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tarsc --version")
  end
end
