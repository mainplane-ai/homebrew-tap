class Mainplane < Formula
  desc "Open-source agent ecosystem across all your computers, browsers and files"
  homepage "https://mainplane.ai"
  version "0.6.9"
  license "MIT"

  on_macos do
    on_arm do
      url "https://dl.mainplane.ai/v#{version}/mainplane-darwin-arm64"
      sha256 "313c3168137c681c26b4fd9fad0cb1c9c4f406df8c7a5ee22b85013f15c5028a"
    end
    on_intel do
      url "https://dl.mainplane.ai/v#{version}/mainplane-darwin-amd64"
      sha256 "0c5e78e44d81aa5d715c97795f485ebd135208f2ea95805bdbf1d38fcd004413"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.mainplane.ai/v#{version}/mainplane-linux-arm64"
      sha256 "f7464ac698d24eb29fb2ff5b852d23080cba321ce967cef14525d3859aaf2758"
    end
    on_intel do
      url "https://dl.mainplane.ai/v#{version}/mainplane-linux-amd64"
      sha256 "059273cc2dd4774e793211a1b93174ee6af65e4fe17a56521d92ba3179b4c368"
    end
  end

  def install
    bin.install Dir["mainplane-*"].first => "mainplane"
  end

  test do
    assert_equal "v#{version}", shell_output("#{bin}/mainplane version").strip
  end
end
