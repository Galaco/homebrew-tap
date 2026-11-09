# Generated from Distribution/homebrew-tap/Casks/cuesplit.rb in the CueSplit repository on each release; edit it there.
cask "cuesplit" do
  version "1.1.0"
  sha256 "b807cb05192c36def83bd9aa4f77db28cce1f871b860198e45c75e0da9e18a93"

  url "https://github.com/Galaco/cuesplit-app/releases/download/v#{version}/CueSplit-#{version}.dmg"
  name "CueSplit"
  desc "Split cue sheet images into tagged FLAC, Apple Lossless or AAC tracks"
  homepage "https://github.com/Galaco/cuesplit-app"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "CueSplit.app"

  zap trash: [
    "~/Library/Application Scripts/me.galaco.cuesplit",
    "~/Library/Containers/me.galaco.cuesplit",
  ]
end
