class TwNoChase < Formula
  desc "Open a TradingWizard trade plan before chasing a ticker"
  homepage "https://www.tradingwizard.ai/"
  url "https://raw.githubusercontent.com/HugoRS00/homebrew-tradingwizard/40f7d828fbec719fff8f6edb82e9b67bda88e7e3/bin/tw-no-chase",
      using: :nounzip
  version "0.1.0"
  sha256 "acc835a7270e3ebb629f7f589b5f04dd5a849e22041072b6c22cd29e6bdffd1a"
  license "MIT"

  def install
    bin.install "tw-no-chase"
  end

  test do
    output = shell_output("#{bin}/tw-no-chase BTCUSDT")
    assert_match "BTCUSDT", output
    assert_match "entry", output
    assert_match "More clean setups. Less profit leakage.", output
  end
end
