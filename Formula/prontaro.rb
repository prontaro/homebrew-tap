class Prontaro < Formula
  desc "Static IPv4 egress and HTTPS/TCP tunnels for your local servers"
  homepage "https://prontaro.com"
  version "0.15.1"

  on_macos do
    on_arm do
      url "https://dl.prontaro.net/cli/v0.15.1/prontaro_darwin_arm64.tar.gz"
      sha256 "376c0f977663b4370ab2ff731da4151091cc465fa818195b2d1b053c0b52dc7e"
    end
    on_intel do
      url "https://dl.prontaro.net/cli/v0.15.1/prontaro_darwin_amd64.tar.gz"
      sha256 "856841e5623597b1140b0429b4338ee641efed994e70669f932104eb16ea6f12"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.prontaro.net/cli/v0.15.1/prontaro_linux_arm64.tar.gz"
      sha256 "3eaa338bc7efbb5a7c93ac6c39688f526d785c6bcfe6b549ebfed2326c6e23c5"
    end
    on_intel do
      url "https://dl.prontaro.net/cli/v0.15.1/prontaro_linux_amd64.tar.gz"
      sha256 "7a78124fb7201ca89cd6111f817b062020797d48e326640efb09c69d337f5f24"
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
