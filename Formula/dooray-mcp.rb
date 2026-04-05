class DoorayMcp < Formula
  desc "Dooray MCP Server - AI assistant integration for Dooray services"
  homepage "https://github.com/dooray-go/dooray_mcp"
  version "1.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/dooray-go/dooray_mcp/releases/download/v1.1.0/dooray-1.1.0-darwin-arm64.tar.gz"
      sha256 "6a9c28115f3c792589d19a2a3ea0d95dab2f8a2ca3aef45bc9ebf1e5027c5719"
    else
      url "https://github.com/dooray-go/dooray_mcp/releases/download/v1.1.0/dooray-1.1.0-darwin-amd64.tar.gz"
      sha256 "e506ee16824acf23e49057c6a3055255890a697c44ce57a58d2c1897f2fc25cf"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/dooray-go/dooray_mcp/releases/download/v1.1.0/dooray-1.1.0-linux-amd64.tar.gz"
      sha256 "e8f8b59093459c42f6e85e588ea2060040e9bdda68f47ddd0383051f574a49c5"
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
