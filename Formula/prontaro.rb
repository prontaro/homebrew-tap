class Prontaro < Formula
  desc "Static IPv4 egress and HTTPS/TCP tunnels for your local servers"
  homepage "https://prontaro.com"
  version "0.3.0"

  on_macos do
    on_arm do
      url "https://dl.prontaro.net/cli/v0.3.0/prontaro_darwin_arm64.tar.gz"
      sha256 "a5458495d2eb6d49db4e952a6aa753ebb59a6d6d8c7767a72237a6b6dde6a58b"
    end
    on_intel do
      url "https://dl.prontaro.net/cli/v0.3.0/prontaro_darwin_amd64.tar.gz"
      sha256 "c6f27ba87539f4c9352ea6c4feb01f9be1a3619bb6d4a89e0b7790be54e71aa3"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.prontaro.net/cli/v0.3.0/prontaro_linux_arm64.tar.gz"
      sha256 "e4ffb76b22296b04661dba86a4d2ace9d44ddd994aef48ff322c477542a1ac47"
    end
    on_intel do
      url "https://dl.prontaro.net/cli/v0.3.0/prontaro_linux_amd64.tar.gz"
      sha256 "16cce486ed77be2b5a2f2139004534cf47e5cf3cc1ebb49ffcbe2704adb2e680"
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
