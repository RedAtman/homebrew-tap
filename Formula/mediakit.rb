class Mediakit < Formula
  desc "Python CLI tool for batch media operations"
  homepage "https://github.com/RedAtman/mediakit"
  license "MIT"

  depends_on "ffmpeg"

  on_macos do
    on_arm do
      url "https://github.com/RedAtman/mediakit/releases/download/v0.1.22/mediakit-macos-arm64"
      sha256 "1887034bafe097863ec4ce735fcf0662183819853b642b98eb51e4c52767f83c"

      def install
        bin.install "mediakit-macos-arm64" => "mediakit"
      end
    end
    on_intel do
      url "https://github.com/RedAtman/mediakit/releases/download/v0.1.22/mediakit-macos-x86_64"
      sha256 "8bd79eff2fa932ed6e5ebc2538f2c0da6aebb3d8abc0b78130add547ffc11120"

      def install
        bin.install "mediakit-macos-x86_64" => "mediakit"
      end
    end
  end

  on_linux do
    url "https://github.com/RedAtman/mediakit/releases/download/v0.1.22/mediakit-linux-x86_64"
    sha256 "ec580fca60ddc9d28a03c95f0a329a6b56ffa1b399d9109ef4c4278e4d7a985a"

    def install
      bin.install "mediakit-linux-x86_64" => "mediakit"
    end
  end

  test do
    system "#{bin}/mediakit", "-v"
  end
end
