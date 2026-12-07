class Prontaro < Formula
  desc "Static IPv4 egress and HTTPS/TCP tunnels for your local servers"
  homepage "https://prontaro.com"
  version "0.12.1"

  on_macos do
    on_arm do
      url "https://dl.prontaro.net/cli/v0.12.1/prontaro_darwin_arm64.tar.gz"
      sha256 "045da64812f12f4ade8cdccf4b22aa9c1b32882b7c0ea4b9de2d6389a3f355a8"
    end
    on_intel do
      url "https://dl.prontaro.net/cli/v0.12.1/prontaro_darwin_amd64.tar.gz"
      sha256 "a409bc7310fd5e801f5f279acbda017857fe16f806241a6d35ee895a228abd11"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.prontaro.net/cli/v0.12.1/prontaro_linux_arm64.tar.gz"
      sha256 "d4826c5faceaeb66f4aca846373d69d46b3a48e465bbd2df29f9332b3758a177"
    end
    on_intel do
      url "https://dl.prontaro.net/cli/v0.12.1/prontaro_linux_amd64.tar.gz"
      sha256 "75b27b1c10d23c9ab1732e272ca57ca78a86f48c84a7c4230f6980351dbcce54"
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
