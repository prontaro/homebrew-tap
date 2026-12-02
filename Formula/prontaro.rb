class Prontaro < Formula
  desc "Static IPv4 egress and HTTPS/TCP tunnels for your local servers"
  homepage "https://prontaro.com"
  version "0.3.3"

  on_macos do
    on_arm do
      url "https://dl.prontaro.net/cli/v0.3.3/prontaro_darwin_arm64.tar.gz"
      sha256 "877e913d906dc38d32b8c358326273a70c500c1e544ff7168b64a6c112a74861"
    end
    on_intel do
      url "https://dl.prontaro.net/cli/v0.3.3/prontaro_darwin_amd64.tar.gz"
      sha256 "1fff653dddb268fc3a540d207779bacdd10e79ff65879973d51e51437117cc21"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.prontaro.net/cli/v0.3.3/prontaro_linux_arm64.tar.gz"
      sha256 "c6be8071c9a109e28750f85c745b453488aebcd02234a000f19f0e72916ab6e2"
    end
    on_intel do
      url "https://dl.prontaro.net/cli/v0.3.3/prontaro_linux_amd64.tar.gz"
      sha256 "975ca86b679d7f36fadbbec21c014341617978bd7c10082ec41b20f00a4ee9b7"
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
