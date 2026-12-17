# Homebrew cask for Pacer. scripts/release.sh fills in the version and the SHA-256 of
# Pacer.zip, then pushes the result to Casks/pacer.rb in alexitaylor/homebrew-tap.
#
# Users install with:
#   brew install --cask alexitaylor/tap/pacer
cask "pacer" do
  version "0.1.0-202612170605"
  sha256 "88c6b6ab0fd3e65a01e5a39e3b8325b91d50692330356e9887e1605812897923"

  url "https://github.com/alexitaylor/pacer-releases/releases/download/v#{version}/Pacer.zip"
  name "Pacer"
  desc "Autocomplete popover for the terminal"
  homepage "https://pacer.sh/"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Pacer.app"
  binary "#{appdir}/Pacer.app/Contents/MacOS/pacer"

  zap trash: [
    "~/Library/Application Support/pacer",
    "~/Library/Caches/io.github.alexitaylor.pacer",
    "~/Library/LaunchAgents/io.github.alexitaylor.pacer.launcher.plist",
    "~/Library/WebKit/io.github.alexitaylor.pacer",
  ]

  caveats <<~EOS
    Run `pacer setup` to add the zsh hooks and start Pacer. Then allow Pacer in
    System Settings > Privacy & Security > Accessibility, and open a new terminal tab.

    After `brew upgrade --cask pacer`, run `pacer restart` to start the new version.

    Before `brew uninstall --cask pacer`, run `pacer uninstall` to remove the zsh hooks.
  EOS
end
