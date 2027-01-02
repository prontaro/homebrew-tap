class Prontaro < Formula
  desc "Static IPv4 egress and HTTPS/TCP tunnels for your local servers"
  homepage "https://prontaro.com"
  version "0.16.0"

  on_macos do
    on_arm do
      url "https://dl.prontaro.net/cli/v0.16.0/prontaro_darwin_arm64.tar.gz"
      sha256 "99db84c33fe2e6b6247c1cb1d445df3b9665550c60884e78e79fe6c1668b7ae1"
    end
    on_intel do
      url "https://dl.prontaro.net/cli/v0.16.0/prontaro_darwin_amd64.tar.gz"
      sha256 "8dca60afe27114f95147054b1d7ea34a88f9ffb2b55787d39baf51d9f7371c9a"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.prontaro.net/cli/v0.16.0/prontaro_linux_arm64.tar.gz"
      sha256 "54ab3a167b6c3d906b15e7863fb3e7cc2c61167712ee410c98aa7d0e63116771"
    end
    on_intel do
      url "https://dl.prontaro.net/cli/v0.16.0/prontaro_linux_amd64.tar.gz"
      sha256 "e5ff29d7564ba144f9990e2a19f39df9f5d9c5a47b7a3b757bd5674cf442d933"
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
