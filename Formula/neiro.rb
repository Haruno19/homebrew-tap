class Neiro < Formula
  desc "Draws your own menu bar background: a wallpaper blur with a tint of your choice"
  homepage "https://github.com/Haruno19/neiro"
  url "https://github.com/Haruno19/neiro/archive/refs/tags/1.0.tar.gz"
  sha256 "d1bf0ceda9832bf321d9811e16685778ee19e775ceb0447c6aec7535b792f9b4"
  head "https://github.com/Haruno19/neiro.git", branch: "master"

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on xcode: :build
  depends_on :macos

  def install
    xcodebuild "-project", "Neiro.xcodeproj",
               "-target", "neiro",
               "-configuration", "Release",
               "-arch", Hardware::CPU.arch,
               "SYMROOT=#{buildpath}/build",
               "OBJROOT=#{buildpath}/build"
    prefix.install "build/Release/neiro.app"
    bin.install_symlink prefix/"neiro.app/Contents/MacOS/neiro"
  end

  def caveats
    <<~EOS
      Turn off System Settings > Menu Bar > Show menu bar background, then run

        neiro install

      to start neiro now and at every login. Before `brew uninstall neiro`, run
      `neiro uninstall` to remove the login item.
    EOS
  end

  test do
    assert_match "tints the menu bar", shell_output("#{bin}/neiro help")
    assert_match "not a hex color", shell_output("#{bin}/neiro color nope 2>&1", 1)
  end
end
