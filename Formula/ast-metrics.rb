class AstMetrics < Formula
  desc "Multi-language code analyzer: complexity, coupling, maintainability"
  homepage "https://ast-metrics.dev"
  version "0.43.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ast-metrics/ast-metrics/releases/download/v0.43.0/ast-metrics_Darwin_arm64"
      sha256 "02c371dc2008a7891258200acbdb70016dacb56c2bc2a7e620704447f180da7b"
    end
    on_intel do
      url "https://github.com/ast-metrics/ast-metrics/releases/download/v0.43.0/ast-metrics_Darwin_x86_64"
      sha256 "cc17a37b9b63ed09c7e8d16c3be1cfed0e274804569872045e2ba0a744d81972"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ast-metrics/ast-metrics/releases/download/v0.43.0/ast-metrics_Linux_arm64"
      sha256 "a433e8ead98e920e8361c355d6442a038244ea695ba625abce3b0ab5fb3bb941"
    end
    on_intel do
      url "https://github.com/ast-metrics/ast-metrics/releases/download/v0.43.0/ast-metrics_Linux_x86_64"
      sha256 "afebb971f6b16878e3a4e58b74e0e6dcf9a9161f34b54547a7799219df789161"
    end
  end

  def install
    bin.install Dir["ast-metrics*"].first => "ast-metrics"
  end

  test do
    system "#{bin}/ast-metrics", "version"
  end
end
