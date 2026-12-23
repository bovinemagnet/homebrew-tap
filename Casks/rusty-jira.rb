cask "rusty-jira" do
  version "0.2.0"
  sha256 "af3611581c77987ba8abebf6fff6bfb340f660570945ee8d99e7d21d9d53f589"

  url "https://github.com/bovinemagnet/rusty-jira/releases/download/v#{version}/rusty-jira-#{version}-macos-aarch64.dmg"
  name "Rusty Jira"
  desc "Keyboard-first desktop client for Jira Cloud"
  homepage "https://github.com/bovinemagnet/rusty-jira"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Rusty Jira.app"

  zap trash: "~/Library/Application Support/rusty-jira"
end
