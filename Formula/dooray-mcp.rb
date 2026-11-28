class DoorayMcp < Formula
  desc "MCP server for AI assistant integration with Dooray services"
  homepage "https://github.com/dooray-go/dooray-mcp"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/dooray-go/dooray-mcp/releases/download/v1.6.0/dooray-1.6.0-darwin-arm64.tar.gz"
      sha256 "4a168368a32d59301ec9bdf287ee29d793789e90b023b9629c1f84aee25cfa03"
    else
      url "https://github.com/dooray-go/dooray-mcp/releases/download/v1.6.0/dooray-1.6.0-darwin-amd64.tar.gz"
      sha256 "63f7e362cf06790752c6a7fa3a8913cdd642f43d59f7b4c86919a74a3e974294"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/dooray-go/dooray-mcp/releases/download/v1.6.0/dooray-1.6.0-linux-amd64.tar.gz"
      sha256 "318e9030adad155ee6a6e4949874c53f28aa94057f5e8eea4896d852eca5e08b"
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
