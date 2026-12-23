class Prontaro < Formula
  desc "Static IPv4 egress and HTTPS/TCP tunnels for your local servers"
  homepage "https://prontaro.com"
  version "0.14.2"

  on_macos do
    on_arm do
      url "https://dl.prontaro.net/cli/v0.14.2/prontaro_darwin_arm64.tar.gz"
      sha256 "0ec7b916709b00d1c15077d4b0979fb8bf5ce57e11e46a8b5411ba261440e57c"
    end
    on_intel do
      url "https://dl.prontaro.net/cli/v0.14.2/prontaro_darwin_amd64.tar.gz"
      sha256 "09d0e5c08231ad5a43b9c16cfeb71ad586075665adcc04710d9230d732bcf853"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.prontaro.net/cli/v0.14.2/prontaro_linux_arm64.tar.gz"
      sha256 "400327a6d57a03c74bbd8580a016dfdb607becdd5e5ef52e32f3fb3b78548d5d"
    end
    on_intel do
      url "https://dl.prontaro.net/cli/v0.14.2/prontaro_linux_amd64.tar.gz"
      sha256 "754d2266c13c0a593a746cd9a0dde6d2fca2698e410d89a4235b69ba67c5b1e9"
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
