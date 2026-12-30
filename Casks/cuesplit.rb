# Generated from Distribution/homebrew-tap/Casks/cuesplit.rb in the CueSplit repository on each release; edit it there.
cask "cuesplit" do
  version "1.3.0"
  sha256 "88fd1d88b283909a14d3f92ae6546b65da23d5463826150fd68b8b4a5e14bacd"

  url "https://github.com/Galaco/cuesplit-app/releases/download/v#{version}/CueSplit-#{version}.dmg"
  name "CueSplit"
  desc "Split cue sheet images into tagged FLAC, Apple Lossless or AAC tracks"
  homepage "https://github.com/Galaco/cuesplit-app"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  # The app updates itself with Sparkle, but copies from before it could still rely on brew upgrade, which skips
  # casks marked auto_updates. Add auto_updates true once few of those are left.

  app "CueSplit.app"

  zap trash: [
    "~/Library/Application Scripts/me.galaco.cuesplit",
    "~/Library/Containers/me.galaco.cuesplit",
  ]
end
