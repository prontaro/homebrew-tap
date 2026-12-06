class Prontaro < Formula
  desc "Static IPv4 egress and HTTPS/TCP tunnels for your local servers"
  homepage "https://prontaro.com"
  version "0.12.0"

  on_macos do
    on_arm do
      url "https://dl.prontaro.net/cli/v0.12.0/prontaro_darwin_arm64.tar.gz"
      sha256 "fd4315e982ba196ef0a7047b873b45a5737b1daa0747011a345aee2b0febbac3"
    end
    on_intel do
      url "https://dl.prontaro.net/cli/v0.12.0/prontaro_darwin_amd64.tar.gz"
      sha256 "9821aa6c557b565e4f2b71209915efbfc77e3482e6627790293bbc877810ddcb"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.prontaro.net/cli/v0.12.0/prontaro_linux_arm64.tar.gz"
      sha256 "fc4321e28e8fa788411faee84b868b2a5eaffc9cf5669428b9d83554966d42eb"
    end
    on_intel do
      url "https://dl.prontaro.net/cli/v0.12.0/prontaro_linux_amd64.tar.gz"
      sha256 "11a3ae95fd72a9558ba771d253d46815933b66c941b30275845aa9346ae0e978"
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
