class Bookkeeper < Formula
  desc "Personal finance tracking CLI tool"
  homepage "https://github.com/RomanKrivetsky/bookkeeper"
  url "$URL"
  sha256 "$SHA256"
  version "$VERSION"

  def install
    bin.install "bookkeeper"
  end

  # Verify that the binary was installed correctly and runs with version output
  test do
    output = shell_output("#{bin}/bookkeeper --version")
    assert_match /BookKeeper v\d+\.\d+\.\d+/, output
  end
end
