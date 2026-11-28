class DoorayMcp < Formula
  desc "MCP server for AI assistant integration with Dooray services"
  homepage "https://github.com/dooray-go/dooray-mcp"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/dooray-go/dooray-mcp/releases/download/v1.6.1/dooray-1.6.1-darwin-arm64.tar.gz"
      sha256 "a28d9828e5d2ff2cba723030f9094cb69d4659ec064a08ea82befcce176caa43"
    else
      url "https://github.com/dooray-go/dooray-mcp/releases/download/v1.6.1/dooray-1.6.1-darwin-amd64.tar.gz"
      sha256 "bf471f8b1f1ddb00c8c00f3268f383064b63b8474adc3b72cab9695c04a124e5"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/dooray-go/dooray-mcp/releases/download/v1.6.1/dooray-1.6.1-linux-amd64.tar.gz"
      sha256 "34a6afe9356c15f43c07d17f1619a745fe232fbd2e2048d529f028fc43357194"
    end
  end

  def install
    bin.install "dooray" => "dooray-mcp"
  end

  def caveats
    <<~EOS
      설치가 완료되었습니다!

      [Claude Desktop 설정]
        claude_desktop_config.json 에 아래 내용을 추가하세요:

        {
          "mcpServers": {
            "dooray": {
              "command": "dooray-mcp",
              "args": ["--token", "{개인토큰}"]
            }
          }
        }

      [Claude Code 설정]
        claude mcp add --scope user dooray -- dooray-mcp --token {개인토큰}

      {개인토큰}은 Dooray 개인 API 토큰으로 교체하세요.
    EOS
  end

  test do
    assert_path_exists bin/"dooray-mcp"
  end
end
