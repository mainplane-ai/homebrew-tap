class Mainplane < Formula
  desc "Open-source agent ecosystem across all your computers, browsers and files"
  homepage "https://mainplane.ai"
  version "0.6.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://dl.mainplane.ai/v#{version}/mainplane-darwin-arm64"
      sha256 "00f03d9c676a10b06c576479083c50ef9d0d8d00a3d0d777a715ad2d6169ddd2"
    end
    on_intel do
      url "https://dl.mainplane.ai/v#{version}/mainplane-darwin-amd64"
      sha256 "0c0880461249d2c6d644c837c8afab3ed6812ebf0dd8b197c0a95ab273f63f1e"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.mainplane.ai/v#{version}/mainplane-linux-arm64"
      sha256 "acad749129a5a4d173d6934b3352283f27fb195d6e7b0985b22c77b62ce38183"
    end
    on_intel do
      url "https://dl.mainplane.ai/v#{version}/mainplane-linux-amd64"
      sha256 "6ff5f860f210c6035043812f714ec2e647bf57ebc314abd855c88368b52d3a0e"
    end
  end

  def install
    bin.install Dir["mainplane-*"].first => "mainplane"
  end

  test do
    assert_equal "v#{version}", shell_output("#{bin}/mainplane version").strip
  end
end
