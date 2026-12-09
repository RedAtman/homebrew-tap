class Mediakit < Formula
  desc "Python CLI tool for batch media operations"
  homepage "https://github.com/RedAtman/mediakit"
  license "MIT"

  depends_on "ffmpeg"

  on_macos do
    on_arm do
      url "https://github.com/RedAtman/mediakit/releases/download/v0.1.21/mediakit-macos-arm64"
      sha256 "9296354bceda5d5435c4f5014b907e1520bd66368ad60722ef7d3632515b92c2"

      def install
        bin.install "mediakit-macos-arm64" => "mediakit"
      end
    end
    on_intel do
      url "https://github.com/RedAtman/mediakit/releases/download/v0.1.21/mediakit-macos-x86_64"
      sha256 "7022e3b6b15c11f4c1232d16875ecddad430e6f31585ba8f533f1129b5283b9a"

      def install
        bin.install "mediakit-macos-x86_64" => "mediakit"
      end
    end
  end

  on_linux do
    url "https://github.com/RedAtman/mediakit/releases/download/v0.1.21/mediakit-linux-x86_64"
    sha256 "ebfdb6abe430ff009bad748d1f2c816ba6c448d4e89033bf6ceca4156e66aca5"

    def install
      bin.install "mediakit-linux-x86_64" => "mediakit"
    end
  end

  test do
    system "#{bin}/mediakit", "-v"
  end
end
