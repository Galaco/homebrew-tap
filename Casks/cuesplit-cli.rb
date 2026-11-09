# Generated from Distribution/homebrew-tap/Casks/cuesplit-cli.rb in the CueSplit repository on each release; edit it there.
cask "cuesplit-cli" do
  version "1.1.0"
  sha256 "177d46f1c184d1bccbca9227fcd7e8834333dcb2b82e1567d16e05cf070eb319"

  url "https://github.com/Galaco/cuesplit-app/releases/download/v#{version}/cuesplit-#{version}-macos.zip"
  name "cuesplit"
  desc "Command-line tool to split cue sheet images into tagged tracks"
  homepage "https://github.com/Galaco/cuesplit-app"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  binary "cuesplit"
  manpage "cuesplit.1"
  bash_completion "cuesplit.bash"
  zsh_completion "_cuesplit"
  fish_completion "cuesplit.fish"

  # No zap stanza: cuesplit keeps no settings or caches.
end
