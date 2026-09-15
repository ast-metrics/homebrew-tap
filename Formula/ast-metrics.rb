class AstMetrics < Formula
  desc "Multi-language code analyzer: complexity, coupling, maintainability"
  homepage "https://ast-metrics.dev"
  version "0.43.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ast-metrics/ast-metrics/releases/download/v0.43.1/ast-metrics_Darwin_arm64"
      sha256 "42c5bd3dbc364d9a980289f228919703aedf3bd5dc4208f12ee9633cee5eb611"
    end
    on_intel do
      url "https://github.com/ast-metrics/ast-metrics/releases/download/v0.43.1/ast-metrics_Darwin_x86_64"
      sha256 "f5be92feed787eac693dc733c7c71e453ef555f838b1cbaf7a42ba458531fa5a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ast-metrics/ast-metrics/releases/download/v0.43.1/ast-metrics_Linux_arm64"
      sha256 "830d0abbf4325f5a3013c4613c60feed0ce3dc7ee075c0dfa82a933f1830244c"
    end
    on_intel do
      url "https://github.com/ast-metrics/ast-metrics/releases/download/v0.43.1/ast-metrics_Linux_x86_64"
      sha256 "42c5fe159f05bac923a112fb16f25d7c4c517561c5ffd42151bd0e4fc4729af2"
    end
  end

  def install
    bin.install Dir["ast-metrics*"].first => "ast-metrics"
  end

  test do
    system "#{bin}/ast-metrics", "version"
  end
end
