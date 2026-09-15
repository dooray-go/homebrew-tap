class DoorayMcp < Formula
  desc "Dooray MCP Server - AI assistant integration for Dooray services"
  homepage "https://github.com/dooray-go/dooray-mcp"
  version "1.4.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/dooray-go/dooray-mcp/releases/download/v1.4.0/dooray-1.4.0-darwin-arm64.tar.gz"
      sha256 "436e124c2e844523a97d3dfbeaa8ef1f877544ae6a8ad8a511f01f666b000f86"
    else
      url "https://github.com/dooray-go/dooray-mcp/releases/download/v1.4.0/dooray-1.4.0-darwin-amd64.tar.gz"
      sha256 "da06d620035f99149ed13c68102f548708e199488ce39a23d951907739252247"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/dooray-go/dooray-mcp/releases/download/v1.4.0/dooray-1.4.0-linux-amd64.tar.gz"
      sha256 "f36dd3ec1baa66e965435ed3984e99dffa8f57064afc887822998455e6cdd1c4"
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
