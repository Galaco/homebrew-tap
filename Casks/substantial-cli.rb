# Generated from Distribution/homebrew-tap/Casks/substantial-cli.rb in the SubStantial repository on each release; edit it there.
cask "substantial-cli" do
  version "1.2.0"
  sha256 "68c47577852007042de4f848554ebc3a14154c09819ef01afc84db72089966be"

  url "https://github.com/Galaco/SubStantial-app/releases/download/v#{version}/substantial-#{version}-macos.zip"
  name "substantial"
  desc "Command-line tool to translate subtitles with a language model"
  homepage "https://github.com/Galaco/SubStantial-app"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  binary "substantial"
  manpage "substantial.1"
  bash_completion "substantial.bash"
  zsh_completion "_substantial"
  fish_completion "substantial.fish"

  # Translations stopped part of the way through, to carry on from.
  zap trash: "~/Library/Caches/SubStantial"
end
