class Prontaro < Formula
  desc "Static IPv4 egress and HTTPS/TCP tunnels for your local servers"
  homepage "https://prontaro.com"
  version "0.11.0"

  on_macos do
    on_arm do
      url "https://dl.prontaro.net/cli/v0.11.0/prontaro_darwin_arm64.tar.gz"
      sha256 "a3810914401c50afadf527fc6e9b4fc289ddeeb23e3aab893fd46fcefb04158a"
    end
    on_intel do
      url "https://dl.prontaro.net/cli/v0.11.0/prontaro_darwin_amd64.tar.gz"
      sha256 "6e465e27bcbab311dd87f4e7aa725fd4d85b879ce045ceacbbed74ea8e677b20"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.prontaro.net/cli/v0.11.0/prontaro_linux_arm64.tar.gz"
      sha256 "ca8ec87cdcf61190f77f41ea41292231d91b664468c30d325ed978deb02d0960"
    end
    on_intel do
      url "https://dl.prontaro.net/cli/v0.11.0/prontaro_linux_amd64.tar.gz"
      sha256 "0aa544070279dee17a8e4a03becb4ed97b05c98bf77155fa046faa0e6d53aa8e"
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
