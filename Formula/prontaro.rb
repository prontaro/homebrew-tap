class Prontaro < Formula
  desc "Static IPv4 egress and HTTPS/TCP tunnels for your local servers"
  homepage "https://prontaro.com"
  version "0.5.1"

  on_macos do
    on_arm do
      url "https://dl.prontaro.net/cli/v0.5.1/prontaro_darwin_arm64.tar.gz"
      sha256 "b1554b8466716a696a8cbccb045b70001ece0eee292afd8c83888794b716438b"
    end
    on_intel do
      url "https://dl.prontaro.net/cli/v0.5.1/prontaro_darwin_amd64.tar.gz"
      sha256 "5eb593b62a33d4cba003032d9532f320ff5f0680b8494674cd3bc84cfcadad60"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.prontaro.net/cli/v0.5.1/prontaro_linux_arm64.tar.gz"
      sha256 "28742f25e42730b85952fdede884363304ebcb3bff7408b521c603536040e051"
    end
    on_intel do
      url "https://dl.prontaro.net/cli/v0.5.1/prontaro_linux_amd64.tar.gz"
      sha256 "b0569add02ef36c18ba22f0dc426fd4efd7f7ae5d892587e6a03bb0b24b6cd22"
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
