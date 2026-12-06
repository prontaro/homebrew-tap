class Prontaro < Formula
  desc "Static IPv4 egress and HTTPS/TCP tunnels for your local servers"
  homepage "https://prontaro.com"
  version "0.9.0"

  on_macos do
    on_arm do
      url "https://dl.prontaro.net/cli/v0.9.0/prontaro_darwin_arm64.tar.gz"
      sha256 "0f51a13598444200a7eced9beced8c5ff5bc29e0345fb14b393d45ab115635b0"
    end
    on_intel do
      url "https://dl.prontaro.net/cli/v0.9.0/prontaro_darwin_amd64.tar.gz"
      sha256 "3461f0f08079ab2148043ebc8c31d6f347f82cadd53c7c7cc8c9bdbde2f1c0b2"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.prontaro.net/cli/v0.9.0/prontaro_linux_arm64.tar.gz"
      sha256 "5cfaf0dec9fc77f29a8e67203cff87ce3f26348de71bfe62428178a897693e1f"
    end
    on_intel do
      url "https://dl.prontaro.net/cli/v0.9.0/prontaro_linux_amd64.tar.gz"
      sha256 "863a8b58c4f7f48373d267197a21e0e9811d9f9ae27d1988c70d6bb406587da2"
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
