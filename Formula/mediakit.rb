class Mediakit < Formula
  desc "Python CLI tool for batch media operations"
  homepage "https://github.com/RedAtman/mediakit"
  license "MIT"

  depends_on "ffmpeg"

  on_macos do
    on_arm do
      url "https://github.com/RedAtman/mediakit/releases/download/v0.1.19/mediakit-macos-arm64"
      sha256 "e574c9898a1a9536fae1b64e724e6ead9d29a9c0cba914d4c506e16fb34a026f"

      def install
        bin.install "mediakit-macos-arm64" => "mediakit"
      end
    end
    on_intel do
      url "https://github.com/RedAtman/mediakit/releases/download/v0.1.19/mediakit-macos-x86_64"
      sha256 "e704edca9158e7b463864c97e8d02efa6e72ac609fa99ef494b2e60f9f66c6cf"

      def install
        bin.install "mediakit-macos-x86_64" => "mediakit"
      end
    end
  end

  on_linux do
    url "https://github.com/RedAtman/mediakit/releases/download/v0.1.19/mediakit-linux-x86_64"
    sha256 "e4037af80dd51f2ef5cf2c0e39e1fbc22e997db3ef7f0608c1848965dbefbd31"

    def install
      bin.install "mediakit-linux-x86_64" => "mediakit"
    end
  end

  test do
    system "#{bin}/mediakit", "-v"
  end
end
