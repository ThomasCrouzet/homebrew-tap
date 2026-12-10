# Homebrew cask template for ThomasCrouzet/homebrew-tap.
#
# The update-homebrew-tap job of .github/workflows/ci.yml fills in the version
# and the checksum and writes the result to Casks/icloud-mcp.rb in the tap
# repository. Do not edit the cask in the tap repository by hand.
#
# The archive holds the signed icloud-mcp binary and the signed, notarized
# IcloudMcpHelper.app. The app stanza puts the helper in /Applications, where
# the server looks for it after the folder of its own binary.
#
# An upgrade from a release before v1.9 removes IcloudMcpReminders.app, the
# previous helper app, with the uninstall stanza. Homebrew runs the uninstall
# stanza of the installed version before it installs the new one. A manual copy
# in ~/Applications stays in place.
cask "icloud-mcp" do
  version "1.12.1"
  sha256 "91d1415b25a2b85cbd14bb2ba43821ca44ad7b801d0a4e9f81ad06c5d7d29441"

  url "https://github.com/ThomasCrouzet/icloud-mcp/releases/download/v#{version}/icloud-mcp-v#{version}-darwin-arm64.tar.gz"
  name "icloud-mcp"
  desc "MCP server for iCloud Calendar, Contacts, Mail, Reminders, Drive and Photos"
  homepage "https://thomascrouzet.github.io/icloud-mcp/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "IcloudMcpHelper.app"
  binary "icloud-mcp"

  uninstall quit: "io.github.thomascrouzet.icloud-mcp.helper",
            delete: "/Applications/IcloudMcpReminders.app"

  caveats <<~EOS
    Reminders, iCloud Drive and Photos stay off until you grant access. Run
    this command at the Mac, in your logged-in session, then accept each macOS
    prompt:
      icloud-mcp helper authorize
    To grant one domain only, add its name:
      icloud-mcp helper authorize photos
    A domain that you leave out keeps its tools off, and you can run the
    command again later.
    Setup and the other domains:
    https://thomascrouzet.github.io/icloud-mcp/macos-helper/
  EOS
end
