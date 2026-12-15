class Lidly < Formula
  desc "Keep a MacBook awake for remote T3 Code sessions"
  homepage "https://github.com/DorukTaneli/lidly"
  url "https://github.com/DorukTaneli/lidly/archive/refs/tags/v1.2.1.tar.gz"
  sha256 "9b3a2a71c9c51e0da92130b2018b6309d87b1813910f6cf9568d76d612a1e4cc"

  depends_on :macos

  def install
    system "./build.sh", libexec/"lidly.app", opt_libexec/"lidly.app/Contents/MacOS/lidly"
    (bin/"lidly").write <<~EOS
      #!/bin/sh
      exec /usr/bin/open "#{opt_libexec}/lidly.app"
    EOS
  end

  def caveats
    "Run lidly to open the menu bar app. Enable Launch at Login in its menu."
  end

  test do
    system "/usr/bin/codesign", "--verify", "--strict", libexec/"lidly.app"
  end
end
