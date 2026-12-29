class AstMetrics < Formula
  desc "Multi-language code analyzer: complexity, coupling, maintainability"
  homepage "https://ast-metrics.dev"
  version "0.46.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ast-metrics/ast-metrics/releases/download/v0.46.0/ast-metrics_Darwin_arm64"
      sha256 "6efdb26e867b6443c0fc715e3822727f74c611d6ecccb265de660a87f4318c77"
    end
    on_intel do
      url "https://github.com/ast-metrics/ast-metrics/releases/download/v0.46.0/ast-metrics_Darwin_x86_64"
      sha256 "49287ceaabed3d77289efe38333feb4ba7f09d58c7d7385340dfb62f565df7db"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ast-metrics/ast-metrics/releases/download/v0.46.0/ast-metrics_Linux_arm64"
      sha256 "7055d1d9f0067d1f3ba82a6c69f9877d3c24feac1b6e7f74374e624e1a07f19b"
    end
    on_intel do
      url "https://github.com/ast-metrics/ast-metrics/releases/download/v0.46.0/ast-metrics_Linux_x86_64"
      sha256 "71c8dfcfb6932e5b5f5c55bf3e5e3a7a96f30852dbf4d804cf68baa47dcf2d56"
    end
  end

  def install
    bin.install Dir["ast-metrics*"].first => "ast-metrics"
  end

  test do
    system "#{bin}/ast-metrics", "version"
  end
end
