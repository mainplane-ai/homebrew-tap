class Mainplane < Formula
  desc "Open-source agent ecosystem across all your computers, browsers and files"
  homepage "https://mainplane.ai"
  version "0.6.7"
  license "MIT"

  on_macos do
    on_arm do
      url "https://dl.mainplane.ai/v#{version}/mainplane-darwin-arm64"
      sha256 "2ea5939cca344707f263cc953decefb07e798525248d16de8f71047508cbe9e2"
    end
    on_intel do
      url "https://dl.mainplane.ai/v#{version}/mainplane-darwin-amd64"
      sha256 "4120aee6cc225ae68afd9f998f7e8d6bd1c7ae2b0fad727e77c113f1e7b68b06"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.mainplane.ai/v#{version}/mainplane-linux-arm64"
      sha256 "4a2e67ec8ffc57a6eea941489b4afc5038507747b67542e0032bbeee90199faf"
    end
    on_intel do
      url "https://dl.mainplane.ai/v#{version}/mainplane-linux-amd64"
      sha256 "471b002e2faacba7a6d1128bee3bf3f7389d6596c0d4a51c1388627edf2d7897"
    end
  end

  def install
    bin.install Dir["mainplane-*"].first => "mainplane"
  end

  test do
    assert_equal "v#{version}", shell_output("#{bin}/mainplane version").strip
  end
end
