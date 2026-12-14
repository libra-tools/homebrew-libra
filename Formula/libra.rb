class Libra < Formula
  desc "AI agent-native version control system with Git on-disk compatibility"
  homepage "https://github.com/libra-tools/libra"
  version "0.30.807"
  license "MIT"

  if OS.mac? && Hardware::CPU.arm?
    url "https://download.libra.tools/libra/releases/v0.30.807/libra-darwin-arm64",
        using: :nounzip
    sha256 "532125c1bc5e275f4069f8328dd4db2dbcedf1bdfa35880fd0a7188d9e01626d"
  elsif OS.linux? && Hardware::CPU.intel?
    url "https://download.libra.tools/libra/releases/v0.30.807/libra-linux-amd64",
        using: :nounzip
    sha256 "bbfa686e9985661cd90b7818ef84fdac798d94121cb16b15e1c5ffb07f169ba5"
  elsif OS.linux? && Hardware::CPU.arm?
    url "https://download.libra.tools/libra/releases/v0.30.807/libra-linux-arm64",
        using: :nounzip
    sha256 "764bdcdb0ac6fc7d67728c4d7d612f6c6a3155febeb16a5b35da229e049b0497"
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
