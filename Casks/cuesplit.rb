# Generated from Distribution/homebrew-tap/Casks/cuesplit.rb in the CueSplit repository on each release; edit it there.
cask "cuesplit" do
  version "1.1.1"
  sha256 "7e74318045b8bb36a2205c3c3e39a4b035697e067dcb7a054d7bc39c2009f7ef"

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
