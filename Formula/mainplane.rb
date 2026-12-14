class Mainplane < Formula
  desc "Open-source agent ecosystem across all your computers, browsers and files"
  homepage "https://mainplane.ai"
  version "0.6.10"
  license "MIT"

  on_macos do
    on_arm do
      url "https://dl.mainplane.ai/v#{version}/mainplane-darwin-arm64"
      sha256 "4f4534e7999b66891de62d6c7677b08aa26f604c6e8134f6a74abe557d9451d1"
    end
    on_intel do
      url "https://dl.mainplane.ai/v#{version}/mainplane-darwin-amd64"
      sha256 "06c9ad4cfd2c9d9320430d5036b0e84e4baa20624d9d84c37fd4777e561ad1fd"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.mainplane.ai/v#{version}/mainplane-linux-arm64"
      sha256 "8b955657528afa634a5f88889bc6a91f92f26b8d3b2c7eff6a695dfc05f43547"
    end
    on_intel do
      url "https://dl.mainplane.ai/v#{version}/mainplane-linux-amd64"
      sha256 "36f148d423ae3ac5bc7ed7ed09a1d4e2472b5c66c34c4c607cfffdd2f7d6bcac"
    end
  end

  def install
    bin.install Dir["mainplane-*"].first => "mainplane"
  end

  test do
    assert_equal "v#{version}", shell_output("#{bin}/mainplane version").strip
  end
end
