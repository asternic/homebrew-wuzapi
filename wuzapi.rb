# Homebrew formula for wuzapi
# Author: Alvaro Ramirez https://xenodium.com

class Wuzapi < Formula
  desc "RESTful API service for WhatsApp using whatsmeow library"
  homepage "https://github.com/asternic/wuzapi"
  url "https://github.com/asternic/wuzapi/archive/refs/heads/main.tar.gz"
  version "1.0.5"
  license "MIT"

  depends_on "go" => :build

  def install
    system "go", "build", "-trimpath", *std_go_args(ldflags: "-s -w")
  end

  def caveats
    <<~EOS
      Configuration:

      - Create a .env file in your working directory or set environment variables
        (see https://github.com/asternic/wuzapi#configuration for details)

      Running modes:
      - HTTP mode (default): wuzapi
        API documentation: http://localhost:8080/api
        Dashboard: http://localhost:8080/dashboard

      - Stdio mode (JSON-RPC): wuzapi -mode=stdio
        Communicates via stdin/stdout

      For more options:
        wuzapi -h
    EOS
  end

  test do
    system "#{bin}/wuzapi", "-version"
  end
end
