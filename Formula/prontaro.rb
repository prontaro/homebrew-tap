class Prontaro < Formula
  desc "Static IPv4 egress and HTTPS/TCP tunnels for your local servers"
  homepage "https://prontaro.com"
  version "0.5.0"

  on_macos do
    on_arm do
      url "https://dl.prontaro.net/cli/v0.5.0/prontaro_darwin_arm64.tar.gz"
      sha256 "146b77ffe8f8fbaa40e61ce12249b2b98259c6984c025989fe131cc7d07c5708"
    end
    on_intel do
      url "https://dl.prontaro.net/cli/v0.5.0/prontaro_darwin_amd64.tar.gz"
      sha256 "3f9631df9847f5eec19bd050c679659f2bfbdb8ea3b1ee50def9ebe3b6fff098"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.prontaro.net/cli/v0.5.0/prontaro_linux_arm64.tar.gz"
      sha256 "384f9d6b1544b463a9922c40989809725a192991f4359ba2b2ffd5f8d7f03c5b"
    end
    on_intel do
      url "https://dl.prontaro.net/cli/v0.5.0/prontaro_linux_amd64.tar.gz"
      sha256 "106e3a05ed30b75f0aa7e7636f412d63930dcb677aaaa858bc8eed8768777ca7"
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
