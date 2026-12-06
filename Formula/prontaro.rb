class Prontaro < Formula
  desc "Static IPv4 egress and HTTPS/TCP tunnels for your local servers"
  homepage "https://prontaro.com"
  version "0.10.0"

  on_macos do
    on_arm do
      url "https://dl.prontaro.net/cli/v0.10.0/prontaro_darwin_arm64.tar.gz"
      sha256 "171c7c9a10f069443dbac459bd1bb3e0f5d7929780200c0df30c37d61f5bcfb5"
    end
    on_intel do
      url "https://dl.prontaro.net/cli/v0.10.0/prontaro_darwin_amd64.tar.gz"
      sha256 "b3ea4569b3e38d35e9aac3b8b7400c3fd0647d5526e3b8ef73e0bae66830e43d"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.prontaro.net/cli/v0.10.0/prontaro_linux_arm64.tar.gz"
      sha256 "68f1ff276cd850af8fe38a8f5fb17ced243dee38d5c1685abe8ad75adaee9b0b"
    end
    on_intel do
      url "https://dl.prontaro.net/cli/v0.10.0/prontaro_linux_amd64.tar.gz"
      sha256 "3de351885bd27775841406e64cc81baedef70392c5469488a4b2b2e3abfd76c4"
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
