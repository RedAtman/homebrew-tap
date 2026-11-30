class Mediakit < Formula
  desc "Python CLI tool for batch media operations"
  homepage "https://github.com/RedAtman/mediakit"
  license "MIT"

  depends_on "ffmpeg"

  on_macos do
    on_arm do
      url "https://github.com/RedAtman/mediakit/releases/download/v0.1.15/mediakit-macos-arm64"
      sha256 "b80bd3bd21f90178953d1d77ce7a72913d00ea25c4db34e66a0475b445f11d4a"

      def install
        bin.install "mediakit-macos-arm64" => "mediakit"
      end
    end
    on_intel do
      url "https://github.com/RedAtman/mediakit/releases/download/v0.1.15/mediakit-macos-x86_64"
      sha256 "6ee51f90cd732d68ef3c42a0c5a065ca1ffabdea2a1a987a55ab9c6472184b66"

      def install
        bin.install "mediakit-macos-x86_64" => "mediakit"
      end
    end
  end

  on_linux do
    url "https://github.com/RedAtman/mediakit/releases/download/v0.1.15/mediakit-linux-x86_64"
    sha256 "489c1df30adc296f457e8eb3ba22c2dd918122202549dd2c2bf2a2383a2294d0"

    def install
      bin.install "mediakit-linux-x86_64" => "mediakit"
    end
  end

  test do
    system "#{bin}/mediakit", "-v"
  end
end
