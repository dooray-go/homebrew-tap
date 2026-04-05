class Doorayctl < Formula
  desc "CLI tool for Dooray Open API"
  homepage "https://github.com/dooray-go/doorayctl"
  version "0.3.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/dooray-go/doorayctl/releases/download/v#{version}/doorayctl.darwin.arm64"
      sha256 "d4f00db91d26080ec17a6381f5e3e8a21babbe2dc84bfd6484c7b8142b69228b"
    else
      url "https://github.com/dooray-go/doorayctl/releases/download/v#{version}/doorayctl.darwin.amd64"
      sha256 "c19a0fcd8d2d87ac71e3dedb2ea4d4cb1fbca9241edf9a76f22adf5a2c4e38dc"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/dooray-go/doorayctl/releases/download/v#{version}/doorayctl.linux.arm64"
      sha256 "a27ae7029b5e6603c989b15ca3b8f10f3df0157c7f2ca5cf8c78de6b9042b848"
    else
      url "https://github.com/dooray-go/doorayctl/releases/download/v#{version}/doorayctl.linux.amd64"
      sha256 "e492de1ea2635687da2b2755ddaa0d243fe7fb7eb4226d9293c9d60fd4691128"
    end
  end

  def install
    binary = Dir["doorayctl*"].first
    bin.install binary => "doorayctl"
  end

  test do
    assert_match "doorayctl", shell_output("#{bin}/doorayctl --help")
  end
end
