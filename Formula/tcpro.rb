class Tcpro < Formula
  desc "Terminal video editor for coding agents"
  homepage "https://github.com/DareDev256/terminal-video-editor"
  url "https://github.com/DareDev256/terminal-video-editor/releases/download/v0.17.0/tcpro-macos-arm64.tar.gz"
  sha256 "4c5c183e7e07387013419fb757aa2989e3bee648bf999da91028f538aacd935e"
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
