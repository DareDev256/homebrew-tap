class Tcpro < Formula
  desc "Terminal video editor for coding agents"
  homepage "https://github.com/DareDev256/terminal-video-editor"
  url "https://github.com/DareDev256/terminal-video-editor/releases/download/v0.16.0/tcpro-macos-arm64.tar.gz"
  sha256 "9228e5d72cf39063054c8c71de10ac15050e7f8c56e4392852abc5dc99619ff3"
  license "MIT"

  depends_on arch: :arm64
  depends_on "ffmpeg"
  depends_on :macos

  def install
    bin.install "tcpro"
  end

  test do
    assert_match "tcpro #{version}", shell_output("#{bin}/tcpro --version")
  end
end
