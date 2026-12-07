class Prontaro < Formula
  desc "Static IPv4 egress and HTTPS/TCP tunnels for your local servers"
  homepage "https://prontaro.com"
  version "0.13.0"

  on_macos do
    on_arm do
      url "https://dl.prontaro.net/cli/v0.13.0/prontaro_darwin_arm64.tar.gz"
      sha256 "8298700bb74c9232b19d7a68b3c13e6051961cfd2c3882e8b05de339662fe791"
    end
    on_intel do
      url "https://dl.prontaro.net/cli/v0.13.0/prontaro_darwin_amd64.tar.gz"
      sha256 "edd4d1e7ea5bf6dea760517e338ec4d38e73bbb91828ea06344acd7aef311152"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.prontaro.net/cli/v0.13.0/prontaro_linux_arm64.tar.gz"
      sha256 "1428efd4cb33eb284a9a0817112e414423193120a115efc70e496e8d8ed40db8"
    end
    on_intel do
      url "https://dl.prontaro.net/cli/v0.13.0/prontaro_linux_amd64.tar.gz"
      sha256 "4b6e6adae6e5c60c12d46b85fafb6cda8bf5b366d588d01425d42e8256234ddf"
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
