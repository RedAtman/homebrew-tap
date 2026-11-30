class Mediakit < Formula
  desc "Python CLI tool for batch media operations"
  homepage "https://github.com/RedAtman/mediakit"
  license "MIT"

  depends_on "ffmpeg"

  on_macos do
    on_arm do
      url "https://github.com/RedAtman/mediakit/releases/download/v0.1.17/mediakit-macos-arm64"
      sha256 "5cbf8974d4ca246de06dbe862b050edf7281334107300b727b8e39cc61f2c194"

      def install
        bin.install "mediakit-macos-arm64" => "mediakit"
      end
    end
    on_intel do
      url "https://github.com/RedAtman/mediakit/releases/download/v0.1.17/mediakit-macos-x86_64"
      sha256 "e5070ccb338448afa054c39d1c62a896bc535e12ab08a4e29d29aa4d4b6f1317"

      def install
        bin.install "mediakit-macos-x86_64" => "mediakit"
      end
    end
  end

  on_linux do
    url "https://github.com/RedAtman/mediakit/releases/download/v0.1.17/mediakit-linux-x86_64"
    sha256 "7be0f50b6263171e83ea38e1e574e9cd34e45b9655f5e4ab8deb04a503fef662"

    def install
      bin.install "mediakit-linux-x86_64" => "mediakit"
    end
  end

  test do
    system "#{bin}/mediakit", "-v"
  end
end
