# Generated from Distribution/homebrew-tap/Casks/cuesplit.rb in the CueSplit repository on each release; edit it there.
cask "cuesplit" do
  version "1.2.0"
  sha256 "1f52f800ad0c4fa0ed9d09c7df13047e998bac1ffa9bfee8650721776faba5dd"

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
