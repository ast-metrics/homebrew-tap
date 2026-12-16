class AstMetrics < Formula
  desc "Multi-language code analyzer: complexity, coupling, maintainability"
  homepage "https://ast-metrics.dev"
  version "0.45.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ast-metrics/ast-metrics/releases/download/v0.45.0/ast-metrics_Darwin_arm64"
      sha256 "f64d0e9f23153589ec49a0c40021ead9ab20ddcfb4358d58c0edbb1ee37a8700"
    end
    on_intel do
      url "https://github.com/ast-metrics/ast-metrics/releases/download/v0.45.0/ast-metrics_Darwin_x86_64"
      sha256 "b9f762b0979510e8fdcd4fb8aa10ac334442fbbd07b67e4318ce7e833286d195"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ast-metrics/ast-metrics/releases/download/v0.45.0/ast-metrics_Linux_arm64"
      sha256 "6cb63c0a269b71488515943524fbeffecd48eef09965966ee91b23842df916c9"
    end
    on_intel do
      url "https://github.com/ast-metrics/ast-metrics/releases/download/v0.45.0/ast-metrics_Linux_x86_64"
      sha256 "10cb055c095f41f90ef48f7f0d63e52e092579d9b064657f7371e93b4b0f82c5"
    end
  end

  def install
    bin.install Dir["ast-metrics*"].first => "ast-metrics"
  end

  test do
    system "#{bin}/ast-metrics", "version"
  end
end
