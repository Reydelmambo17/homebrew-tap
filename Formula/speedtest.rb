class Speedtest < Formula
  desc "Ookla Speedtest CLI"
  homepage "https://speedtest.net/apps/cli"
  url "https://install.speedtest.net/app/cli/ookla-speedtest-1.2.0-linux-x86_64.tgz"
  sha256 "5690596c54ff9bed63fa3732f818a05dbc2db19ad36ed68f21ca5f64d5cfeeb7"
  version "1.2.0"

  def install
    bin.install "speedtest"
    man.mkpath
    man5.install "speedtest.5"
    doc.install "speedtest.md"    
  end

  test do
    assert_match /\b1\.2\.0\b/, shell_output("#{bin}/speedtest --version")
  end
end
