class Mediakit < Formula
  desc "Python CLI tool for batch media operations"
  homepage "https://github.com/RedAtman/mediakit"
  license "MIT"

  depends_on "ffmpeg"

  on_macos do
    on_arm do
      url "https://github.com/RedAtman/mediakit/releases/download/v0.1.16/mediakit-macos-arm64"
      sha256 "b8f50414c5e673a1aaaacc2b68bcc19f169ebbecacad175eec40270c81fef133"

      def install
        bin.install "mediakit-macos-arm64" => "mediakit"
      end
    end
    on_intel do
      url "https://github.com/RedAtman/mediakit/releases/download/v0.1.16/mediakit-macos-x86_64"
      sha256 "3b96f048312858017a9a349ab049aebcba196e8a9cf0c7e79b13e08c930e6ff7"

      def install
        bin.install "mediakit-macos-x86_64" => "mediakit"
      end
    end
  end

  on_linux do
    url "https://github.com/RedAtman/mediakit/releases/download/v0.1.16/mediakit-linux-x86_64"
    sha256 "e8a7d3703d2c72154d289119da031066ac7f3db3bcf5217b835a066929ebf311"

    def install
      bin.install "mediakit-linux-x86_64" => "mediakit"
    end
  end

  test do
    system "#{bin}/mediakit", "-v"
  end
end
