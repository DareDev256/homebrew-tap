class Tcpro < Formula
  desc "Terminal video editor for coding agents"
  homepage "https://github.com/DareDev256/terminal-video-editor"
  url "https://github.com/DareDev256/terminal-video-editor/releases/download/v0.16.1/tcpro-macos-arm64.tar.gz"
  sha256 "fbaa2429d0955f5a400244b813761e11643b72675455c51f0099acd9e1e0fb59"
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
