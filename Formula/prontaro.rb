class Prontaro < Formula
  desc "Static IPv4 egress and HTTPS/TCP tunnels for your local servers"
  homepage "https://prontaro.com"
  version "0.8.0"

  on_macos do
    on_arm do
      url "https://dl.prontaro.net/cli/v0.8.0/prontaro_darwin_arm64.tar.gz"
      sha256 "0c3e7146a42450a170306a694a5490ffc9c1c705dcf88aac5e8ea9b14ce20010"
    end
    on_intel do
      url "https://dl.prontaro.net/cli/v0.8.0/prontaro_darwin_amd64.tar.gz"
      sha256 "a92572afb007b1c71e6892e9adb8a3a42e36d0c816825c5481f44fdc1e771f14"
    end
  end

  on_linux do
    on_arm do
      url "https://dl.prontaro.net/cli/v0.8.0/prontaro_linux_arm64.tar.gz"
      sha256 "5b9f3eae70ba85d7f0d4d2a9c3f4c17a649c3d951b18508169773a4c3f6aeda8"
    end
    on_intel do
      url "https://dl.prontaro.net/cli/v0.8.0/prontaro_linux_amd64.tar.gz"
      sha256 "5f145a9d6e9f6a0d575d5e9940a4f675fceab8c3e50d66ec1155318234a60b36"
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
