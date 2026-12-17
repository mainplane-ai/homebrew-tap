class Mainplane < Formula
  desc "Open-source agent ecosystem across all your computers, browsers and files"
  homepage "https://mainplane.ai"
  version "0.6.11"
  license "MIT"

  on_macos do
    on_arm do
      url "https://dl.mainplane.ai/v#{version}/mainplane-darwin-arm64"
      sha256 "8b6812f4a87632e92235091d24534b2118516c3d5d418ba3fd5376a97aff163d"
    end
    on_intel do
      url "https://dl.mainplane.ai/v#{version}/mainplane-darwin-amd64"
      sha256 "5112d807e33133d4aad8c4e25c76f7deab8d8002e278f1e685cbb87f87639b47"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.mainplane.ai/v#{version}/mainplane-linux-arm64"
      sha256 "21b55ba347fc146ac6eb800cfa439fcbde5f73b4836bf17ba5261c71cb7a3326"
    end
    on_intel do
      url "https://dl.mainplane.ai/v#{version}/mainplane-linux-amd64"
      sha256 "e62ee6db74aa8564cfd22543a072aee1e5580f0c23a6c7497e2003f549ae14ee"
    end
  end

  def install
    bin.install Dir["mainplane-*"].first => "mainplane"
  end

  test do
    assert_equal "v#{version}", shell_output("#{bin}/mainplane version").strip
  end
end
