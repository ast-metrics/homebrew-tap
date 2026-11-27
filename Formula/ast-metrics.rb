class AstMetrics < Formula
  desc "Multi-language code analyzer: complexity, coupling, maintainability"
  homepage "https://ast-metrics.dev"
  version "0.44.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/ast-metrics/ast-metrics/releases/download/v0.44.0/ast-metrics_Darwin_arm64"
      sha256 "ae7dcf246928c1995c584b920c2fbee4048455f44fa17701369fbdfdcb1adb72"
    end
    on_intel do
      url "https://github.com/ast-metrics/ast-metrics/releases/download/v0.44.0/ast-metrics_Darwin_x86_64"
      sha256 "bc7e5a46d1abc9cdba4034fdd309404f3905baba9cbd5ee1a249359bf2d327e6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/ast-metrics/ast-metrics/releases/download/v0.44.0/ast-metrics_Linux_arm64"
      sha256 "e90b26be012daa743956e47094a87b2145e23a3004c1737f8d71d317c8e2e6d1"
    end
    on_intel do
      url "https://github.com/ast-metrics/ast-metrics/releases/download/v0.44.0/ast-metrics_Linux_x86_64"
      sha256 "b1f412033425385fd4496910882d51de4192686840bda379b63be95180e2e401"
    end
  end

  def install
    bin.install Dir["ast-metrics*"].first => "ast-metrics"
  end

  test do
    system "#{bin}/ast-metrics", "version"
  end
end
