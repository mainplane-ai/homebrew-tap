class Mainplane < Formula
  desc "Open-source agent ecosystem across all your computers, browsers and files"
  homepage "https://mainplane.ai"
  version "0.6.13"
  license "MIT"

  on_macos do
    on_arm do
      url "https://dl.mainplane.ai/v#{version}/mainplane-darwin-arm64"
      sha256 "091bfcc426999175341f615b8263d8a85be25d3f1b32cd827fe28865a6ca1aeb"
    end
    on_intel do
      url "https://dl.mainplane.ai/v#{version}/mainplane-darwin-amd64"
      sha256 "aed81dbea34dc6317285a13b712cd1aac7c059a26610d180cdb68ea7b036f7d7"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.mainplane.ai/v#{version}/mainplane-linux-arm64"
      sha256 "39b57fe6bc6e82804137ae364edb84276e7a45d92622a0f2b80bc0f53fa1c546"
    end
    on_intel do
      url "https://dl.mainplane.ai/v#{version}/mainplane-linux-amd64"
      sha256 "8e9583d7d44d1fbb494f9c9a589a8f5f950cc4869faddfe88f6022183e3800c5"
    end
  end

  def install
    bin.install Dir["mainplane-*"].first => "mainplane"
  end

  test do
    assert_equal "v#{version}", shell_output("#{bin}/mainplane version").strip
  end
end
