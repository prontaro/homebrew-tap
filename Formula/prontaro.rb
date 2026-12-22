class Prontaro < Formula
  desc "Static IPv4 egress and HTTPS/TCP tunnels for your local servers"
  homepage "https://prontaro.com"
  version "0.14.1"

  on_macos do
    on_arm do
      url "https://dl.prontaro.net/cli/v0.14.1/prontaro_darwin_arm64.tar.gz"
      sha256 "2ecd181b46e8c1153de7a0d01a2ef93fb0937c38af60cec7f71d117b62512a90"
    end
    on_intel do
      url "https://dl.prontaro.net/cli/v0.14.1/prontaro_darwin_amd64.tar.gz"
      sha256 "ebe09ef6e7648b665283ba4564e154b17ba6f3a90a8691f34e2ec1b75e912ef5"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.prontaro.net/cli/v0.14.1/prontaro_linux_arm64.tar.gz"
      sha256 "026ea94d81e70d323a225be5683d3fd136847e965402a190bd9dab8232b76e59"
    end
    on_intel do
      url "https://dl.prontaro.net/cli/v0.14.1/prontaro_linux_amd64.tar.gz"
      sha256 "74027da5ac1eac647eb40cf0c723cea94203968189fc0923543a6c024458a0ec"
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
