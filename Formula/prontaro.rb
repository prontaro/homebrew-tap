class Prontaro < Formula
  desc "Static IPv4 egress and HTTPS/TCP tunnels for your local servers"
  homepage "https://prontaro.com"
  version "0.7.0"

  on_macos do
    on_arm do
      url "https://dl.prontaro.net/cli/v0.7.0/prontaro_darwin_arm64.tar.gz"
      sha256 "646154a3f74b5326cf79cbbbf5bad9923f609a0043170d2980d3813e8d018414"
    end
    on_intel do
      url "https://dl.prontaro.net/cli/v0.7.0/prontaro_darwin_amd64.tar.gz"
      sha256 "dfa5e3fc788823bd15ceb2a88d930f0a0dc59b8a82edf9eb7530da217ee9dd32"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.prontaro.net/cli/v0.7.0/prontaro_linux_arm64.tar.gz"
      sha256 "939d56f6351a8779cd53fd10d06b85e28025a9ebcdf8174e4c283c9be5b45638"
    end
    on_intel do
      url "https://dl.prontaro.net/cli/v0.7.0/prontaro_linux_amd64.tar.gz"
      sha256 "7a33f1aa2bf56c927eaf6893b61631262a692d29d6ffba3e01706578081b3980"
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
