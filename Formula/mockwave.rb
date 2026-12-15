class Mockwave < Formula
  desc "Open-source multi-protocol mock server (HTTP, GraphQL, SOAP, gRPC)"
  homepage "https://github.com/lfdubiela/mockwave"
  version "0.27.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/lfdubiela/mockwave/releases/download/v0.27.0/mockwave-darwin-arm64"
      sha256 "41bc1cfafcaf799359ec7ac2eab9cf66c957535129c34543ada75453fca9053b"
    else
      url "https://github.com/lfdubiela/mockwave/releases/download/v0.27.0/mockwave-darwin-amd64"
      sha256 "c2226af2459045304545b3e8bb27362adf2eaa40a2ecfa69158d2fc46a601747"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/lfdubiela/mockwave/releases/download/v0.27.0/mockwave-linux-arm64"
      sha256 "3353be2b32192993186495cc42c9ba9a10733ef5a80f523d382f88fb3e446797"
    else
      url "https://github.com/lfdubiela/mockwave/releases/download/v0.27.0/mockwave-linux-amd64"
      sha256 "e770dff3f19fd0438e75ac16c068f68fa50bc653d0e2bba0ea164f91c875b5b5"
    end
  end

  def install
    bin.install Dir["mockwave*"].reject { |f| f.end_with?(".sha256") }.first => "mockwave"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mockwave version")
  end
end
