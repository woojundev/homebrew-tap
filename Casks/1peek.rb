# Template for woojundev/homebrew-tap Casks/1peek.rb.
# The release workflow fills in version and sha256 when a release is published.
cask "1peek" do
  version "0.2.2"
  sha256 "bc3ed16bd096f652cf2b1eead0fe5847a841590bb23f788becf347d33fcc4f3f"

  url "https://github.com/woojundev/1peek/releases/download/v#{version}/1Peek_#{version}_universal.dmg"
  name "1Peek"
  desc "Read KakaoTalk messages without clearing the unread count"
  homepage "https://1peek.jundev.me"

  auto_updates true
  depends_on macos: ">= :ventura"

  app "1Peek.app"

  zap trash: [
    "~/Library/Application Support/dev.woojun.onepeek",
    "~/Library/Caches/dev.woojun.onepeek",
    "~/Library/LaunchAgents/1Peek.plist",
    "~/Library/Saved Application State/dev.woojun.onepeek.savedState",
    "~/Library/WebKit/dev.woojun.onepeek",
  ]
end
