class Mediakit < Formula
  desc "Python CLI tool for batch media operations"
  homepage "https://github.com/RedAtman/mediakit"
  license "MIT"

  depends_on "ffmpeg"

  on_macos do
    on_arm do
      url "https://github.com/RedAtman/mediakit/releases/download/v0.1.23/mediakit-macos-arm64"
      sha256 "b37cb1e8c9b3020215f547fb0cd70e9af037fb05c8766013902f827615b02091"

      def install
        bin.install "mediakit-macos-arm64" => "mediakit"
      end
    end
    on_intel do
      url "https://github.com/RedAtman/mediakit/releases/download/v0.1.23/mediakit-macos-x86_64"
      sha256 "cdde25b13876b2330ce71a456589e4ddf4f96bd2fb181f1561d7002d2724582d"

      def install
        bin.install "mediakit-macos-x86_64" => "mediakit"
      end
    end
  end

  on_linux do
    url "https://github.com/RedAtman/mediakit/releases/download/v0.1.23/mediakit-linux-x86_64"
    sha256 "0dd2bb702550c14789dd55f6327d7908d8bc73a82b2bfaf47e8ffb8591fae0a0"

    def install
      bin.install "mediakit-linux-x86_64" => "mediakit"
    end
  end

  test do
    system "#{bin}/mediakit", "-v"
  end
end
