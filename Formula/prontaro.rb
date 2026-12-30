class Prontaro < Formula
  desc "Static IPv4 egress and HTTPS/TCP tunnels for your local servers"
  homepage "https://prontaro.com"
  version "0.14.3"

  on_macos do
    on_arm do
      url "https://dl.prontaro.net/cli/v0.14.3/prontaro_darwin_arm64.tar.gz"
      sha256 "ad21632f12483bfed02c46da592779a6c508ce7bfab471b1aef39a1db377890c"
    end
    on_intel do
      url "https://dl.prontaro.net/cli/v0.14.3/prontaro_darwin_amd64.tar.gz"
      sha256 "e6a162fba2e1326d89425740e8553ab8df76abee275c4682d4ec6651e2875914"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.prontaro.net/cli/v0.14.3/prontaro_linux_arm64.tar.gz"
      sha256 "43a61f3df1b30bcae9a05ebc4dc9ee5c5da836e65910ba4885cc0b5fcda8ebf2"
    end
    on_intel do
      url "https://dl.prontaro.net/cli/v0.14.3/prontaro_linux_amd64.tar.gz"
      sha256 "10e4650491afa37fb65112b898b57108ad0ee998c010f0fee4af47706848c2b3"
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
