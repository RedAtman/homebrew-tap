class Mediakit < Formula
  desc "Python CLI tool for batch media operations"
  homepage "https://github.com/RedAtman/mediakit"
  license "MIT"

  depends_on "ffmpeg"

  on_macos do
    on_arm do
      url "https://github.com/RedAtman/mediakit/releases/download/v0.1.18/mediakit-macos-arm64"
      sha256 "4bb4e7954e04c374f41534474d0d8a8d71e7df17f4cfe9a771c1652a2d5665be"

      def install
        bin.install "mediakit-macos-arm64" => "mediakit"
      end
    end
    on_intel do
      url "https://github.com/RedAtman/mediakit/releases/download/v0.1.18/mediakit-macos-x86_64"
      sha256 "21c7d70115e46177c86ba78b00012dc7e47fe884dbd271cee283bbb7dca1cbe3"

      def install
        bin.install "mediakit-macos-x86_64" => "mediakit"
      end
    end
  end

  on_linux do
    url "https://github.com/RedAtman/mediakit/releases/download/v0.1.18/mediakit-linux-x86_64"
    sha256 "4e23deac2da29542e7c9eaa27d769bef7d47e5d7936bb514c23abd68a1fe5ad2"

    def install
      bin.install "mediakit-linux-x86_64" => "mediakit"
    end
  end

  test do
    system "#{bin}/mediakit", "-v"
  end
end
