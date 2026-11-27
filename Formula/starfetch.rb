class Starfetch < Formula
  desc "Command-line tool that displays constellations"
  homepage "https://github.com/Haruno19/starfetch"
  url "https://github.com/Haruno19/starfetch/archive/refs/tags/0.0.5.tar.gz"
  sha256 "a11f62916eeab39231fc4ee38235c5aacd63f2db9d8ff0f7daf7af3a3b5b9125"
  license "GPL-3.0-only"
  head "https://github.com/Haruno19/starfetch.git", branch: "main"

  livecheck do
    url :stable
    strategy :github_latest
  end

  def install
    # opt_pkgshare stays the same across upgrades, which matters because
    # starfetch saves absolute constellation paths in ~/.fileToParseWithConstellations.txt
    system "make", "DATA_DIR=#{opt_pkgshare}/"
    bin.install "starfetch"
    pkgshare.install Dir["res/*"]
  end

  test do
    assert_match "Orion", shell_output("#{bin}/starfetch -n orion")
    assert_match "Орион", shell_output("#{bin}/starfetch bg -n orion")
    assert_match "オリオン座", shell_output("#{bin}/starfetch ja -n orion")
    assert_match "orion", shell_output("#{bin}/starfetch -l")
  end
end
