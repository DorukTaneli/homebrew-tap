class Lidly < Formula
  desc "Keep a MacBook awake for remote T3 Code sessions"
  homepage "https://github.com/DorukTaneli/lidly"
  url "https://github.com/DorukTaneli/lidly/archive/refs/tags/v1.1.tar.gz"
  sha256 "c086f7c496f74c4127460d3abe73e904359a96a235c12a55891af8295f9ffd21"

  depends_on :macos
  depends_on xcode: [:build, :clt]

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
