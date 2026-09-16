class DoorayMcp < Formula
  desc "Dooray MCP Server - AI assistant integration for Dooray services"
  homepage "https://github.com/dooray-go/dooray-mcp"
  version "1.5.0-beta.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/dooray-go/dooray-mcp/releases/download/v1.5.0-beta.1/dooray-1.5.0-beta.1-darwin-arm64.tar.gz"
      sha256 "c4c60df8fc0a3664bb19baf83d62f96d6880b99b7b6fcd68a3742df9c72f620b"
    else
      url "https://github.com/dooray-go/dooray-mcp/releases/download/v1.5.0-beta.1/dooray-1.5.0-beta.1-darwin-amd64.tar.gz"
      sha256 "7c0bff76dee2b9743d02a1a2a80cbda5095fb7455e0e7bb9d9068fe2e8aed4f8"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/dooray-go/dooray-mcp/releases/download/v1.5.0-beta.1/dooray-1.5.0-beta.1-linux-amd64.tar.gz"
      sha256 "47373a13495ba7f8f3d3c20bb469dc3f7d7947e13ddf4205063023640fe91f46"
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
