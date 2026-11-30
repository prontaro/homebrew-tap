class Prontaro < Formula
  desc "Static IPv4 egress and HTTPS/TCP tunnels for your local servers"
  homepage "https://prontaro.com"
  version "0.2.3"

  on_macos do
    on_arm do
      url "https://dl.prontaro.net/cli/v0.2.3/prontaro_darwin_arm64.tar.gz"
      sha256 "3ef0c7bd800eee74e35bad2652b16acec0ed436e9e29591a159ca805da0662c7"
    end
    on_intel do
      url "https://dl.prontaro.net/cli/v0.2.3/prontaro_darwin_amd64.tar.gz"
      sha256 "d1b4a292e624d4cc10e746b79d1f8cddad473ea5cf1c71f8ad12ca12567c02cd"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.prontaro.net/cli/v0.2.3/prontaro_linux_arm64.tar.gz"
      sha256 "29ce94f48554c731d9d11b6f8310851c9015f927fcaa11f9548931451e7ee5f4"
    end
    on_intel do
      url "https://dl.prontaro.net/cli/v0.2.3/prontaro_linux_amd64.tar.gz"
      sha256 "514a86a92948f0cf5fc1d929ff4808fb7c42c3946e18f4508d6feb19f07e4d03"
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
