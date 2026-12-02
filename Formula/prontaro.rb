class Prontaro < Formula
  desc "Static IPv4 egress and HTTPS/TCP tunnels for your local servers"
  homepage "https://prontaro.com"
  version "0.3.1"

  on_macos do
    on_arm do
      url "https://dl.prontaro.net/cli/v0.3.1/prontaro_darwin_arm64.tar.gz"
      sha256 "544d1650affb4b1b0f1c42a1a96c2b426bc1c408a1f50af81463fdaba0595917"
    end
    on_intel do
      url "https://dl.prontaro.net/cli/v0.3.1/prontaro_darwin_amd64.tar.gz"
      sha256 "64621e04cdd00ece75c1d54b82013f31083a548b2efa911433f590670ffc24d2"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.prontaro.net/cli/v0.3.1/prontaro_linux_arm64.tar.gz"
      sha256 "0f6eab61a00ee207b118fa6079186b36f756b649294d842af5117d019c3a8612"
    end
    on_intel do
      url "https://dl.prontaro.net/cli/v0.3.1/prontaro_linux_amd64.tar.gz"
      sha256 "47a60f3c0d36223fec6d718e72ce9564e8895cfe0e7c8519bcb759c163654fa6"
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
