# Generated from Distribution/homebrew-tap/Casks/substantial.rb in the SubStantial repository on each release; edit it there.
cask "substantial" do
  version "1.2.0"
  sha256 "bb25ebd7440c3970c5ed18146b354165aee0193b49d5a3dd0abdb1a216d28879"

  url "https://github.com/Galaco/SubStantial-app/releases/download/v#{version}/SubStantial-#{version}.dmg"
  name "SubStantial"
  desc "Translate whole folders of subtitles with a language model"
  homepage "https://github.com/Galaco/SubStantial-app"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "SubStantial.app"

  # The models downloaded and what's read from videos are in the container too. API keys stay in the keychain.
  # The bridge AI apps start (Contents/Helpers/substantial-mcp) has a sandbox of its own.
  zap trash: [
    "~/Library/Application Scripts/me.galaco.substantial",
    "~/Library/Application Scripts/me.galaco.substantial.mcp-bridge",
    "~/Library/Containers/me.galaco.substantial",
    "~/Library/Containers/me.galaco.substantial.mcp-bridge",
  ]
end
