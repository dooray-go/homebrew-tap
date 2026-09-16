class DoorayMcp < Formula
  desc "MCP server for AI assistant integration with Dooray services"
  homepage "https://github.com/dooray-go/dooray-mcp"
  version "1.5.0-beta.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/dooray-go/dooray-mcp/releases/download/v1.5.0-beta.2/dooray-1.5.0-beta.2-darwin-arm64.tar.gz"
      sha256 "761c4e79be61b8a82aaea6898683d05266e94f7fddab1d42ea3151e9304e5f07"
    else
      url "https://github.com/dooray-go/dooray-mcp/releases/download/v1.5.0-beta.2/dooray-1.5.0-beta.2-darwin-amd64.tar.gz"
      sha256 "d3fcf4791665fec514629ddb78e0cfbdec489260d3bdbe3f760b066442b90694"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/dooray-go/dooray-mcp/releases/download/v1.5.0-beta.2/dooray-1.5.0-beta.2-linux-amd64.tar.gz"
      sha256 "f749b456d658bc1506b9e453956a65045dcd384d913a5e11c8a5a43e41161119"
    end
  end

  def install
    if OS.mac?
      if Hardware::CPU.arm?
        bin.install "dooray.darwin.arm64" => "dooray-mcp"
      else
        bin.install "dooray.darwin.amd64" => "dooray-mcp"
      end
    elsif OS.linux?
      bin.install "dooray.linux.amd64" => "dooray-mcp"
    end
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
