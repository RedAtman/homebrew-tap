class Mediakit < Formula
  desc "Python CLI tool for batch media operations"
  homepage "https://github.com/RedAtman/mediakit"
  license "MIT"

  depends_on "ffmpeg"

  on_macos do
    on_arm do
      url "https://github.com/RedAtman/mediakit/releases/download/v0.1.24/mediakit-macos-arm64"
      sha256 "fb11acfd976ae19b079dd3c8d3e95319bc26bb1076b8f0c0143607a18433cea9"

      def install
        bin.install "mediakit-macos-arm64" => "mediakit"
      end
    end
    on_intel do
      url "https://github.com/RedAtman/mediakit/releases/download/v0.1.24/mediakit-macos-x86_64"
      sha256 "f0dcaa9209163fc63999e8dc09dd8342a714a3d27b7f88b06ba77b6e89dda0db"

      def install
        bin.install "mediakit-macos-x86_64" => "mediakit"
      end
    end
  end

  on_linux do
    url "https://github.com/RedAtman/mediakit/releases/download/v0.1.24/mediakit-linux-x86_64"
    sha256 "e7c2ad2f2be0f93b8d415b460fd73bd6f94a487b06865a46c83b440ddb17b05f"

    def install
      bin.install "mediakit-linux-x86_64" => "mediakit"
    end
  end

  test do
    system "#{bin}/mediakit", "-v"
  end
end
