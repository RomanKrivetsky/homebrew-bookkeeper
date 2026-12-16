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
end
