class DoorayMcp < Formula
  desc "Dooray MCP Server - AI assistant integration for Dooray services"
  homepage "https://github.com/dooray-go/dooray_mcp"
  version "1.0.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/dooray-go/dooray_mcp/releases/download/v1.0.0/dooray-1.0.0-darwin-arm64.tar.gz"
      sha256 "c92955b8804eed06bc2921bbd4156487967b7206b83adaf4c6480dc4d54ec05d"
    else
      url "https://github.com/dooray-go/dooray_mcp/releases/download/v1.0.0/dooray-1.0.0-darwin-amd64.tar.gz"
      sha256 "4c5d594322a1dba34dc2e5b0f68819c3b95d5234337840939534dad9f7db78be"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/dooray-go/dooray_mcp/releases/download/v1.0.0/dooray-1.0.0-linux-amd64.tar.gz"
      sha256 "4e217499a8a2769ac0e57a723cc751d72f2a69d7843a1e046d142951965c9c8a"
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
