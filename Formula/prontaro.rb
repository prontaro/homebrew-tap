class Prontaro < Formula
  desc "Static IPv4 egress and HTTPS/TCP tunnels for your local servers"
  homepage "https://prontaro.com"
  version "0.14.0"

  on_macos do
    on_arm do
      url "https://dl.prontaro.net/cli/v0.14.0/prontaro_darwin_arm64.tar.gz"
      sha256 "462430a3e4b375a8380d36b5dd06bcedea0b05612568966efff0d6a3cec8d30b"
    end
    on_intel do
      url "https://dl.prontaro.net/cli/v0.14.0/prontaro_darwin_amd64.tar.gz"
      sha256 "1180dbc9ac0ba1fad11ab4971a2d3f3a1cb9a86fc56f00390f5a0dcbb76399ab"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.prontaro.net/cli/v0.14.0/prontaro_linux_arm64.tar.gz"
      sha256 "75168ffdb496f74b901488664417aee510250b810599bec5b6e8d39729d0d6b4"
    end
    on_intel do
      url "https://dl.prontaro.net/cli/v0.14.0/prontaro_linux_amd64.tar.gz"
      sha256 "22986da5174271c213fa2c098c4263abd944665a94beac816699d6a3c1ae38e3"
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
