class Prontaro < Formula
  desc "Static IPv4 egress and HTTPS/TCP tunnels for your local servers"
  homepage "https://prontaro.com"
  version "0.2.2"

  on_macos do
    on_arm do
      url "https://dl.prontaro.net/cli/v0.2.2/prontaro_darwin_arm64.tar.gz"
      sha256 "1ba72d0c41b21276f2fa5a793e356c5a715b9d1bfa2fade10d42235233b75de3"
    end
    on_intel do
      url "https://dl.prontaro.net/cli/v0.2.2/prontaro_darwin_amd64.tar.gz"
      sha256 "ee7a68e599c23ac69a3ec27597a649ed830e0e107fa6719548a5e0135888c35e"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.prontaro.net/cli/v0.2.2/prontaro_linux_arm64.tar.gz"
      sha256 "df7dfbb5832852ff5dd9b443b6c65bf4db65299302f5e4da269af2b35153f588"
    end
    on_intel do
      url "https://dl.prontaro.net/cli/v0.2.2/prontaro_linux_amd64.tar.gz"
      sha256 "5f5524e283f8bc7e4abea369829858fa950a17cd01102364bcb12990847779d4"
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
