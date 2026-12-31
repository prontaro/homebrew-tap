class Prontaro < Formula
  desc "Static IPv4 egress and HTTPS/TCP tunnels for your local servers"
  homepage "https://prontaro.com"
  version "0.15.0"

  on_macos do
    on_arm do
      url "https://dl.prontaro.net/cli/v0.15.0/prontaro_darwin_arm64.tar.gz"
      sha256 "f1c7106190a43aa378c4fc44df5713e42c32071dab3dae38ea3abbdc5b7affb1"
    end
    on_intel do
      url "https://dl.prontaro.net/cli/v0.15.0/prontaro_darwin_amd64.tar.gz"
      sha256 "ab0c3db10a5cebabdcac40a61ef3e6973601663be20c51b5197b792176cbd494"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.prontaro.net/cli/v0.15.0/prontaro_linux_arm64.tar.gz"
      sha256 "ac61035167102058debc03480b3dc4286f6ca3090e2909034593f8bcf0998229"
    end
    on_intel do
      url "https://dl.prontaro.net/cli/v0.15.0/prontaro_linux_amd64.tar.gz"
      sha256 "561dc0eba7c04e297f1c1e9e0ed2c01ab7f7bb6e29aec7573cf6dd9b147dafb5"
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
