class DoorayMcp < Formula
  desc "MCP server for AI assistant integration with Dooray services"
  homepage "https://github.com/dooray-go/dooray-mcp"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/dooray-go/dooray-mcp/releases/download/v1.5.0/dooray-1.5.0-darwin-arm64.tar.gz"
      sha256 "a14ee7aa1c2da759cec4874c1f18bb2bcfa532cb5608cf27aa1fa70e9e641c73"
    else
      url "https://github.com/dooray-go/dooray-mcp/releases/download/v1.5.0/dooray-1.5.0-darwin-amd64.tar.gz"
      sha256 "9d6eac991d45d224ec29f51b7d40429fbcc16df110f22e059d6f1ca35d5263aa"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/dooray-go/dooray-mcp/releases/download/v1.5.0/dooray-1.5.0-linux-amd64.tar.gz"
      sha256 "c8dbb3badda3106eb6f2ca6ad9e8e6a87023d45f15bdbe44e9e0c1d331d8898d"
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
