class Bookkeeper < Formula
  desc "Personal finance tracking CLI tool"
  homepage "https://github.com/RomanKrivetsky/bookkeeper"
  url "https://github.com/RomanKrivetsky/bookkeeper/releases/download/0.0.1/bookkeeper"
  sha256 "1152e04788c01566eaebff728ce0965f024f22648e25f56015ecbbeeb254e708"
  version "0.0.1"

  def install
    bin.install "bookkeeper"
  end

  # Verify that the binary was installed correctly and runs with version output
  test do
    output = shell_output("#{bin}/bookkeeper --version")
    assert_match /BookKeeper v\d+\.\d+\.\d+/, output
  end

  private

  def download_strategy
    DownloadStrategyWithAuth.new(url, name, version)
  end
end

# Custom download strategy with GitHub token support for private repositories
class DownloadStrategyWithAuth < CurlDownloadStrategy
  def curl_download_opts
    opts = super
    if ENV['HOMEBREW_GITHUB_TOKEN'].present?
      opts += ["--header", "Authorization: token #{ENV['HOMEBREW_GITHUB_TOKEN']}"]
    end
    opts
  end
end
