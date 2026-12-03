cask "summertime" do
  version "0.4.0"
  sha256 "874d6746bd8b044f6cba398ab195d32722ecc2d7f9234321cc12c2539b2c8d9c"

  url "https://github.com/thesmiletapes/summertime/releases/download/v#{version}/summertime-#{version}-macos-universal.pkg",
      verified: "github.com/thesmiletapes/summertime/"
  name "summertime"
  desc "Minimalist lo-fi VST3 and CLAP audio plugin"
  homepage "https://github.com/thesmiletapes/summertime"

  livecheck do
    url :url
    strategy :github_latest
  end

  pkg "summertime-#{version}-macos-universal.pkg"

  uninstall pkgutil: [
    "com.thesmiletapes.summertime.clap.pkg",
    "com.thesmiletapes.summertime.vst3.pkg",
  ]

  caveats <<~EOS
    summertime is ad-hoc signed. If your DAW or macOS Gatekeeper blocks the plugin, run:
      sudo xattr -cr /Library/Audio/Plug-Ins/VST3/summertime.vst3
      sudo xattr -cr /Library/Audio/Plug-Ins/CLAP/summertime.clap

    User presets are stored in:
      ~/Library/Application Support/thesmiletapes/summertime/presets
  EOS
end
