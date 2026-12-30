class Prontaro < Formula
  desc "Static IPv4 egress and HTTPS/TCP tunnels for your local servers"
  homepage "https://prontaro.com"
  version "0.14.6"

  on_macos do
    on_arm do
      url "https://dl.prontaro.net/cli/v0.14.6/prontaro_darwin_arm64.tar.gz"
      sha256 "87f26cb5ad7db4b8b80706b9f8f83740d575edef944075dcc5d9c9e975ed3e77"
    end
    on_intel do
      url "https://dl.prontaro.net/cli/v0.14.6/prontaro_darwin_amd64.tar.gz"
      sha256 "e0b4ef51bc2f0d964b58cea3f3937d62c0a6ed5e4d852a6465e50f665d985178"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.prontaro.net/cli/v0.14.6/prontaro_linux_arm64.tar.gz"
      sha256 "7c7fc90cb37dcd5005cd0ebf07225dc5a0f40452bc758ff05a3e10324c31c8e8"
    end
    on_intel do
      url "https://dl.prontaro.net/cli/v0.14.6/prontaro_linux_amd64.tar.gz"
      sha256 "f810a418c76538e5289202ea67c7ed7d4af9a7a6c2ebc0e7fb6901e4187ea29f"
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
