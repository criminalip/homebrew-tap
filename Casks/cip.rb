cask "cip" do
  arch arm: "arm64", intel: "amd64"

  version "1.0.1"
  sha256 arm:   "2f798362aed05d9be241b6c08ecb675e7eb95d9c70e8405e22c48b996a515463",
         intel: "99179632bab919516ae1fb90bc27008a1bb2094dc0a76606564b7d3ea9c955f4"

  url "https://github.com/criminalip/criminalip-cli/releases/download/v#{version}/cip_#{version}_darwin_#{arch}.tar.gz",
      verified: "github.com/criminalip/criminalip-cli/"
  name "Criminal IP CLI"
  desc "Command-line client for Criminal IP"
  homepage "https://www.criminalip.io/"

  depends_on :macos

  binary "cip"
  bash_completion "completions/cip.bash"
  zsh_completion "completions/cip.zsh"
  fish_completion "completions/cip.fish"
end
