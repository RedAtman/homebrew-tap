class Mediakit < Formula
  desc "Python CLI tool for batch media operations"
  homepage "https://github.com/RedAtman/mediakit"
  license "MIT"

  depends_on "ffmpeg"

  on_macos do
    on_arm do
      url "https://github.com/RedAtman/mediakit/releases/download/v0.1.14/mediakit-macos-arm64"
      sha256 "58c678b06552ab06321f8628df8ace17c5def54238684dd6cf6fb41d69f44552"

      def install
        bin.install "mediakit-macos-arm64" => "mediakit"
      end
    end
    on_intel do
      url "https://github.com/RedAtman/mediakit/releases/download/v0.1.14/mediakit-macos-x86_64"
      sha256 "c4fb399e78e86f51150f79beed1e103b196e811cf0d90840a1fc29a8b865d37d"

      def install
        bin.install "mediakit-macos-x86_64" => "mediakit"
      end
    end
  end

  on_linux do
    url "https://github.com/RedAtman/mediakit/releases/download/v0.1.14/mediakit-linux-x86_64"
    sha256 "e98b96a90b6b84fda2c450b2c770caec75798539c29963239c49e966e6d2c5a9"

    def install
      bin.install "mediakit-linux-x86_64" => "mediakit"
    end
  end

  test do
    system "#{bin}/mediakit", "-v"
  end
end
