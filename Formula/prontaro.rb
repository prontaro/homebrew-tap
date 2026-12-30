class Prontaro < Formula
  desc "Static IPv4 egress and HTTPS/TCP tunnels for your local servers"
  homepage "https://prontaro.com"
  version "0.14.4"

  on_macos do
    on_arm do
      url "https://dl.prontaro.net/cli/v0.14.4/prontaro_darwin_arm64.tar.gz"
      sha256 "fdc3a32a797f9f1ccfd1264099d577d2774d9f97584861f75ff1588a97587e12"
    end
    on_intel do
      url "https://dl.prontaro.net/cli/v0.14.4/prontaro_darwin_amd64.tar.gz"
      sha256 "833bc9b928e1df9150a860554a580ae2a0902e4dc5cd88374eb58b66ca2dfe8a"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.prontaro.net/cli/v0.14.4/prontaro_linux_arm64.tar.gz"
      sha256 "8ae6532a8bfa9756b034dc677608aa13c4300da6f29d76e40a3b0f6f6a4ad46b"
    end
    on_intel do
      url "https://dl.prontaro.net/cli/v0.14.4/prontaro_linux_amd64.tar.gz"
      sha256 "517f56f138462d7738397ac6e2f31f4a63bf5c5a9a5f19de7f9b2aa4881beff9"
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
