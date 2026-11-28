class DoorayMcp < Formula
  desc "MCP server for AI assistant integration with Dooray services"
  homepage "https://github.com/dooray-go/dooray-mcp"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/dooray-go/dooray-mcp/releases/download/v1.6.2/dooray-1.6.2-darwin-arm64.tar.gz"
      sha256 "20b851dd136ee4d720aec98791f93a3899dd5fe7da184167ac15843fa194cd63"
    else
      url "https://github.com/dooray-go/dooray-mcp/releases/download/v1.6.2/dooray-1.6.2-darwin-amd64.tar.gz"
      sha256 "62bba4fccf7507ad1db5d40e7a78091e61917c09b14def4403532369d3d9259d"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/dooray-go/dooray-mcp/releases/download/v1.6.2/dooray-1.6.2-linux-amd64.tar.gz"
      sha256 "b977a4aed9497e8c74b02a9f165c2cdc4a6f3d506b3006e214d1512860c1b05b"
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
