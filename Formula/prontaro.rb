class Prontaro < Formula
  desc "Static IPv4 egress and HTTPS/TCP tunnels for your local servers"
  homepage "https://prontaro.com"
  version "0.4.0"

  on_macos do
    on_arm do
      url "https://dl.prontaro.net/cli/v0.4.0/prontaro_darwin_arm64.tar.gz"
      sha256 "e24c54e65cb0f7962968b5121ff73b64fcaab1116199c30ac530afa82fd503dd"
    end
    on_intel do
      url "https://dl.prontaro.net/cli/v0.4.0/prontaro_darwin_amd64.tar.gz"
      sha256 "6a84aa758c2ce86f6cde5c5d23681f35eb893cde22a37294eb066078cc302cdb"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.prontaro.net/cli/v0.4.0/prontaro_linux_arm64.tar.gz"
      sha256 "ceff96a2ac0812dfafe284c86f4bd7977f8e15e5decceb776a4ce8b9e8190ca2"
    end
    on_intel do
      url "https://dl.prontaro.net/cli/v0.4.0/prontaro_linux_amd64.tar.gz"
      sha256 "9f13969e4998ed12b7a95a6e1ceeb425b43c20272629e5824434f1ec47579630"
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
