class DoorayMcp < Formula
  desc "Dooray MCP Server - AI assistant integration for Dooray services"
  homepage "https://github.com/dooray-go/dooray-mcp"
  version "1.3.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/dooray-go/dooray-mcp/releases/download/v1.3.0/dooray-1.3.0-darwin-arm64.tar.gz"
      sha256 "ba4b98ee4fb0289bbeeb54d0f688c45a932786850e9c984d81efb8233203b5d6"
    else
      url "https://github.com/dooray-go/dooray-mcp/releases/download/v1.3.0/dooray-1.3.0-darwin-amd64.tar.gz"
      sha256 "3c9c89b51d2ce32b2e591e8eeb5e5fe3460169c9abe20004678f32190043c746"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/dooray-go/dooray-mcp/releases/download/v1.3.0/dooray-1.3.0-linux-amd64.tar.gz"
      sha256 "83dd0d60463090e2589ad41cf2fea43e145171d96ca611dddb1046f9981ef11d"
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
    assert_predicate bin/"dooray-mcp", :exist?
  end
end
