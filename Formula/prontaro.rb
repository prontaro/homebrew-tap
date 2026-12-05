class Prontaro < Formula
  desc "Static IPv4 egress and HTTPS/TCP tunnels for your local servers"
  homepage "https://prontaro.com"
  version "0.6.0"

  on_macos do
    on_arm do
      url "https://dl.prontaro.net/cli/v0.6.0/prontaro_darwin_arm64.tar.gz"
      sha256 "87b9fbaf1d4ef3ff5872674984326dcae1eb400da19c88efc030db2091fd114f"
    end
    on_intel do
      url "https://dl.prontaro.net/cli/v0.6.0/prontaro_darwin_amd64.tar.gz"
      sha256 "e32962caf29512b3e97b2e3f38d2eb76343dae31a4c8c559d490710354ec63d4"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.prontaro.net/cli/v0.6.0/prontaro_linux_arm64.tar.gz"
      sha256 "d41c9828a1a88aab792c1e3f9849d49e8815957dd774f5d2d6014e8437140a59"
    end
    on_intel do
      url "https://dl.prontaro.net/cli/v0.6.0/prontaro_linux_amd64.tar.gz"
      sha256 "466a920ebf2fa03865e8dcb0bd47685bdfe6ea0a739ff68a6d0fc9b38cb9acc5"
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
