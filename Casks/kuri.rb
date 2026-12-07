cask "kuri" do
  version "0.2.3"
  sha256 "384b21908daf07d06371799d2c1be1c0f2bc9a217a1e1cfe9cecb2f3dafd321b"

  url "https://github.com/Haruno19/kuri/releases/download/#{version}/Kuri-#{version}.dmg"
  name "Kuri"
  desc "Native app for working with local and hosted language models"
  homepage "https://github.com/Haruno19/kuri"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Kuri.app"
  binary "#{appdir}/Kuri.app/Contents/Helpers/kuri"

  zap trash: [
    "~/.config/kuri",
    "~/Library/Caches/io.github.haruno19.Kuri",
    "~/Library/Caches/io.github.haruno19.Kuri.cli",
    "~/Library/HTTPStorages/io.github.haruno19.Kuri",
    "~/Library/HTTPStorages/io.github.haruno19.Kuri.cli",
    "~/Library/Preferences/io.github.haruno19.Kuri.plist",
  ]
end
