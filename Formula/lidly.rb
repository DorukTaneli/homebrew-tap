class Lidly < Formula
  desc "Keep a MacBook awake for remote T3 Code sessions"
  homepage "https://github.com/DorukTaneli/lidly"
  url "https://github.com/DorukTaneli/lidly/archive/refs/tags/v1.2.tar.gz"
  sha256 "9bbd3b944b97b233c5f3700abadd475bb557ff12b3b0ad8bda03ee24159cedb1"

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
