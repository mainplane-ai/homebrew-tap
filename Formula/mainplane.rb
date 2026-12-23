class Mainplane < Formula
  desc "Open-source agent ecosystem across all your computers, browsers and files"
  homepage "https://mainplane.ai"
  version "0.6.14"
  license "MIT"

  on_macos do
    on_arm do
      url "https://dl.mainplane.ai/v#{version}/mainplane-darwin-arm64"
      sha256 "61ff9cd1c920937341156ea2e745648c1e47ad2d575faa6d7f04543bd96c2831"
    end
    on_intel do
      url "https://dl.mainplane.ai/v#{version}/mainplane-darwin-amd64"
      sha256 "7c1f7bf3c37bd91f31a227c77928d8c33fad9ad07e690308b35d30a7a4fb07cc"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.mainplane.ai/v#{version}/mainplane-linux-arm64"
      sha256 "fdb383bc3715f8c93041d2732a23055d8107c6034b3b950c78104b676ba4afd0"
    end
    on_intel do
      url "https://dl.mainplane.ai/v#{version}/mainplane-linux-amd64"
      sha256 "ac861b743376550879014570c1ee4cb439e27de5ea7e4076cf6ed89a943f45f3"
    end
  end

  def install
    bin.install Dir["mainplane-*"].first => "mainplane"
  end

  test do
    assert_equal "v#{version}", shell_output("#{bin}/mainplane version").strip
  end
end
