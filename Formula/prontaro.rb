class Prontaro < Formula
  desc "Static IPv4 egress and HTTPS/TCP tunnels for your local servers"
  homepage "https://prontaro.com"
  version "0.14.5"

  on_macos do
    on_arm do
      url "https://dl.prontaro.net/cli/v0.14.5/prontaro_darwin_arm64.tar.gz"
      sha256 "d8794db1f3b006b1d281ae7f76185d704e220dc5579dd25d992314a30a7ee9e5"
    end
    on_intel do
      url "https://dl.prontaro.net/cli/v0.14.5/prontaro_darwin_amd64.tar.gz"
      sha256 "8d3b23483d635ea7753e6ad10521ef3122e3897cc442095e247d78088f9fd569"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.prontaro.net/cli/v0.14.5/prontaro_linux_arm64.tar.gz"
      sha256 "455bbb798d2564b973d4fa27364b45cbd1bedf00bf45a67047470a5d5384123e"
    end
    on_intel do
      url "https://dl.prontaro.net/cli/v0.14.5/prontaro_linux_amd64.tar.gz"
      sha256 "ff2a10e1549f82c45051fcf7526038cbf961ca5b55b7d95104ef8a7ef4c48505"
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
