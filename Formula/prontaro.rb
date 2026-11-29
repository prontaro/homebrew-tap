class Prontaro < Formula
  desc "Static IPv4 egress and HTTPS/TCP tunnels for your local servers"
  homepage "https://prontaro.com"
  version "0.2.1"

  on_macos do
    on_arm do
      url "https://dl.prontaro.net/cli/v0.2.1/prontaro_darwin_arm64.tar.gz"
      sha256 "6413f08c87cf63a72f7d737a0f6e85e22f0f68f63d96d51204361f312e05e410"
    end
    on_intel do
      url "https://dl.prontaro.net/cli/v0.2.1/prontaro_darwin_amd64.tar.gz"
      sha256 "f676f34b9c5ff4fe6fa3cb065086090146dac07951519744b0106357c8f835ed"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.prontaro.net/cli/v0.2.1/prontaro_linux_arm64.tar.gz"
      sha256 "43bafc6842fb1e3ae8d7f95fae38c5d9c6b77ff94caf468220ba7c60152118b9"
    end
    on_intel do
      url "https://dl.prontaro.net/cli/v0.2.1/prontaro_linux_amd64.tar.gz"
      sha256 "432624c1d1b11f3393e13654717a590a96f138e7adae9194f7379533d9974d74"
    end
  end

  def install
    bin.install "prontaro"
    generate_completions_from_executable(bin/"prontaro", "completion")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/prontaro version")
  end
end
