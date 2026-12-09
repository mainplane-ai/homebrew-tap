class Mainplane < Formula
  desc "Open-source agent ecosystem across all your computers, browsers and files"
  homepage "https://mainplane.ai"
  version "0.6.8"
  license "MIT"

  on_macos do
    on_arm do
      url "https://dl.mainplane.ai/v#{version}/mainplane-darwin-arm64"
      sha256 "c6b6b054d9f02cf1d0f438d88e70c468cc4fae3b0f0aa1c1019910da6ede115f"
    end
    on_intel do
      url "https://dl.mainplane.ai/v#{version}/mainplane-darwin-amd64"
      sha256 "1d1f8f960c6da431aa3d478249ca5cae2100577f86130f934e163e7b61f1996a"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.mainplane.ai/v#{version}/mainplane-linux-arm64"
      sha256 "2006e8c01c9b4fdd156833a2f27a5e59a6963d94e4c0977bc2da5511f14bf828"
    end
    on_intel do
      url "https://dl.mainplane.ai/v#{version}/mainplane-linux-amd64"
      sha256 "7e2498acf5bc64ae25a1322ee51ae4016fe03fe0bff54e551cc20b36fd0ff653"
    end
  end

  def install
    bin.install Dir["mainplane-*"].first => "mainplane"
  end

  test do
    assert_equal "v#{version}", shell_output("#{bin}/mainplane version").strip
  end
end
