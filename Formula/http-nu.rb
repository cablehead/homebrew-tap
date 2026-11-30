class HttpNu < Formula
  desc "The surprisingly performant, Datastar-ready, Nushell-scriptable HTTP server that fits in your back pocket"
  homepage "https://github.com/cablehead/http-nu"
  url "https://github.com/cablehead/http-nu/releases/download/v0.19.1/http-nu-v0.19.1-darwin-arm64.tar.gz"
  sha256 "f62ebe0f4b201da00886817869ecdfda75205111fa58dfe9469b8cd4e0dc280d"
  license "MIT"
  version "0.19.1"

  def install
    bin.install "http-nu"
  end

  test do
    system "#{bin}/http-nu", "--version"
  end
end
