class Prontaro < Formula
  desc "Static IPv4 egress and HTTPS/TCP tunnels for your local servers"
  homepage "https://prontaro.com"
  version "0.3.2"

  on_macos do
    on_arm do
      url "https://dl.prontaro.net/cli/v0.3.2/prontaro_darwin_arm64.tar.gz"
      sha256 "920f1c7ff93868c6f12e41e5f3b6c9d7590ee0123603fd300fc36681b66f92f8"
    end
    on_intel do
      url "https://dl.prontaro.net/cli/v0.3.2/prontaro_darwin_amd64.tar.gz"
      sha256 "16e3e5ac132d816c89ad446d44e20f59402dfe82448eb6f467a4c9c57b1141bc"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.prontaro.net/cli/v0.3.2/prontaro_linux_arm64.tar.gz"
      sha256 "8105c63a1f291fb075c7c95dcddeab57d8bbce50359a66c59405c34ed7fb9526"
    end
    on_intel do
      url "https://dl.prontaro.net/cli/v0.3.2/prontaro_linux_amd64.tar.gz"
      sha256 "7041d890b52793f9ca1c2cea7b027958fc2a44712128334bbbb2204ea8588971"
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
