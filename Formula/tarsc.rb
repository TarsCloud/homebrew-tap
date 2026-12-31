class Tarsc < Formula
  desc "IDL compiler for the Tars RPC framework"
  homepage "https://github.com/TarsCloud/protoc"
  version "1.1.6"
  license "BSD-3-Clause"

  on_macos do
    on_arm do
      url "https://github.com/TarsCloud/protoc/releases/download/v1.1.6/tarsc-v1.1.6-darwin-arm64.zip"
      sha256 "b02e28daed6166b52916b3f8f3d362780b15edc06809e68da03ea6247b155c43"
    end
    on_intel do
      url "https://github.com/TarsCloud/protoc/releases/download/v1.1.6/tarsc-v1.1.6-darwin-amd64.zip"
      sha256 "bff33c5d837ed068f6075338788db6ee11f9ea17de356cb81d12874fdb8d53a7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/TarsCloud/protoc/releases/download/v1.1.6/tarsc-v1.1.6-linux-arm64.zip"
      sha256 "df21e9f8578237ca5225bc3cc33aed52cafeca39279ec37747e3e70f43407d9d"
    end
    on_intel do
      url "https://github.com/TarsCloud/protoc/releases/download/v1.1.6/tarsc-v1.1.6-linux-amd64.zip"
      sha256 "0c1feda07ef03381713c102cc3f17ee5ee1746ba2bd2dd97440e16c94c411feb"
    end
  end

  def install
    bin.install "tarsc"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tarsc --version")
  end
end
