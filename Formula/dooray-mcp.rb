class DoorayMcp < Formula
  desc "Dooray MCP Server - AI assistant integration for Dooray services"
  homepage "https://github.com/dooray-go/dooray-mcp"
  version "1.2.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/dooray-go/dooray-mcp/releases/download/v1.2.0/dooray-1.2.0-darwin-arm64.tar.gz"
      sha256 "6d73bcc1d7283c4005d393e6bad3633a9e3832ab69292876c53d584f3bd7e53d"
    else
      url "https://github.com/dooray-go/dooray-mcp/releases/download/v1.2.0/dooray-1.2.0-darwin-amd64.tar.gz"
      sha256 "fd83a7972c92a1484f233894c18d43cc17e1af7ccfc3bf9ff005167d908f3ac8"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/dooray-go/dooray-mcp/releases/download/v1.2.0/dooray-1.2.0-linux-amd64.tar.gz"
      sha256 "2382fc167254438136d37d0f67f8a52fff8ea1465b54ce3c179d08fa5f84cabc"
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
