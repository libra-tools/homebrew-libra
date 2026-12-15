class Libra < Formula
  desc "AI agent-native version control system with Git on-disk compatibility"
  homepage "https://github.com/libra-tools/libra"
  version "0.30.808"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.libra.tools/libra/releases/v0.30.808/libra-darwin-arm64",
        using: :nounzip
    sha256 "3650afc721826c0eebe7270970d69b9354f7acb63683ecdcfd33416788d82762"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://download.libra.tools/libra/releases/v0.30.808/libra-linux-amd64",
        using: :nounzip
    sha256 "08615033697ea25b48537cd50f220f6050c7d6fe9c1e77059f994a3922c60500"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://download.libra.tools/libra/releases/v0.30.808/libra-linux-arm64",
        using: :nounzip
    sha256 "e76055cced077572a698741b1c09735e4d037cebcf7dd9a51f57078d49d7badd"
  else
    odie "Libra does not publish a Homebrew binary for this platform yet."
  end

  def install
    binary = Dir["libra-*"].first
    odie "Downloaded Libra binary was not staged" unless binary

    chmod 0755, binary
    bin.install binary => "libra"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/libra --version")
  end
end
