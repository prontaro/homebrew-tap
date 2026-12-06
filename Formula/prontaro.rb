class Prontaro < Formula
  desc "Static IPv4 egress and HTTPS/TCP tunnels for your local servers"
  homepage "https://prontaro.com"
  version "0.9.1"

  on_macos do
    on_arm do
      url "https://dl.prontaro.net/cli/v0.9.1/prontaro_darwin_arm64.tar.gz"
      sha256 "c50fa1b4e2ea667fbaa31cfbefc22e78551ff81f867cc6e922595eea32e5a4fd"
    end
    on_intel do
      url "https://dl.prontaro.net/cli/v0.9.1/prontaro_darwin_amd64.tar.gz"
      sha256 "41b99484e32654216cf2fc3ead171e9f392b23775733d5f7c821fc6449bc9406"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.prontaro.net/cli/v0.9.1/prontaro_linux_arm64.tar.gz"
      sha256 "18853ebb6333fcdbb96a556b120b307b30f9bbc1b1f6419e2deeaa798cd85c34"
    end
    on_intel do
      url "https://dl.prontaro.net/cli/v0.9.1/prontaro_linux_amd64.tar.gz"
      sha256 "464ee29d4bd053b58dc22ef8d18898fd74fd353ffe5f351ce0b3ff8cc58ce15e"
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
