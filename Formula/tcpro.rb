class Tcpro < Formula
  desc "Terminal video editor for coding agents"
  homepage "https://github.com/DareDev256/terminal-video-editor"
  url "https://github.com/DareDev256/terminal-video-editor/releases/download/v0.15.0/tcpro-macos-arm64.tar.gz"
  sha256 "ee8c11e6ba4377bea58a4985a04376e911ed7da590fc1efca2566e728700d157"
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
