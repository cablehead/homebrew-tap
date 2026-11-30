class CrossStream < Formula
  desc "An event stream store for personal, local-first use, specializing in event sourcing."
  homepage "https://github.com/cablehead/xs"
  url "https://github.com/cablehead/xs/releases/download/v0.16.1/cross-stream-v0.16.1-macos.tar.gz"
  sha256 "f5e9056fd439874ebe942250fb647938c66a755c2dd564c7efbbecfd7cd1022b"
  license "MIT"
  version "0.16.1"

  def install
    bin.install "xs"
  end

  service do
    run [opt_bin/"xs", "serve", File.join(Dir.home, ".local/share/cross.stream/store")]
  end

  test do
    system "#{bin}/xs", "--version"
  end
end
