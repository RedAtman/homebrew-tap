class Mediakit < Formula
  desc "Python CLI tool for batch media operations"
  homepage "https://github.com/RedAtman/mediakit"
  license "MIT"

  depends_on "ffmpeg"

  on_macos do
    on_arm do
      url "https://github.com/RedAtman/mediakit/releases/download/v0.1.20/mediakit-macos-arm64"
      sha256 "ecf66d57866ab4bb041a400afe13404bfff432bd4164f201012050cb90ca2af8"

      def install
        bin.install "mediakit-macos-arm64" => "mediakit"
      end
    end
    on_intel do
      url "https://github.com/RedAtman/mediakit/releases/download/v0.1.20/mediakit-macos-x86_64"
      sha256 "46dc15718181276d0c1f0015e27fbc32d6eff357bcbcea02d7d48f33b097f762"

      def install
        bin.install "mediakit-macos-x86_64" => "mediakit"
      end
    end
  end

  on_linux do
    url "https://github.com/RedAtman/mediakit/releases/download/v0.1.20/mediakit-linux-x86_64"
    sha256 "328e4a14ffc3d1452f303bcf00a7b2f4cab8893ed0cc3791c15496b180356bb1"

    def install
      bin.install "mediakit-linux-x86_64" => "mediakit"
    end
  end

  test do
    system "#{bin}/mediakit", "-v"
  end
end
