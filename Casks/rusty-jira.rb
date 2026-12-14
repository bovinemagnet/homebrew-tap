cask "rusty-jira" do
  version "0.1.0"
  sha256 "e9e73f949ee96f4179d95666a51ffe6d895f82fb09bb16d6848408f200d58207"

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
