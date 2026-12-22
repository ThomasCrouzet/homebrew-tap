# Homebrew cask template for ThomasCrouzet/homebrew-tap.
#
# The update-homebrew-tap job of .github/workflows/ci.yml fills in the version
# and the checksum and writes the result to Casks/icloud-mcp.rb in the tap
# repository. Do not edit the cask in the tap repository by hand.
#
# The macOS archive holds the signed icloud-mcp binary and the signed,
# notarized IcloudMcpHelper.app. The app stanza puts the helper in
# /Applications, where the server looks for it after the folder of its own
# binary. The Linux archives hold the binary only: the helper app, its
# uninstall stanza, and its caveats stay inside on_macos. Homebrew on Linux
# installs the binary through the binary stanza, after it checks the SHA-256
# of the archive that fits the CPU. The cask installs the same archive bytes
# that the release signs, so the cosign signature and the provenance
# attestation of that archive still verify.
#
# An upgrade from a release before v1.9 removes IcloudMcpReminders.app, the
# previous helper app, with the uninstall stanza. Homebrew runs the uninstall
# stanza of the installed version before it installs the new one. A manual copy
# in ~/Applications stays in place.
cask "icloud-mcp" do
  version "1.15.0"

  on_macos do
    sha256 "fc59ff75d97e6d9e85e6a9c8d2c305a14ed3b95eb9df8d75a57ab262a2232c75"

    url "https://github.com/ThomasCrouzet/icloud-mcp/releases/download/v#{version}/icloud-mcp-v#{version}-darwin-arm64.tar.gz"

    depends_on arch: :arm64
    depends_on macos: :sonoma

    app "IcloudMcpHelper.app"

    uninstall quit:   "io.github.thomascrouzet.icloud-mcp.helper",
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
  on_linux do
    on_arm do
      sha256 "5a210d749117426f8e8b8bf74f06e7cb91cd85f50ca6cdd739a095457cd0bd6e"

      url "https://github.com/ThomasCrouzet/icloud-mcp/releases/download/v#{version}/icloud-mcp-v#{version}-linux-arm64.tar.gz"
    end
    on_intel do
      sha256 "a439a54b3ccc813b5f0cc7ddac849688272a29f2d0ba34f6db7f3b73c0342e74"

      url "https://github.com/ThomasCrouzet/icloud-mcp/releases/download/v#{version}/icloud-mcp-v#{version}-linux-amd64.tar.gz"
    end
  end

  name "icloud-mcp"
  desc "MCP server for iCloud Calendar, Contacts, Mail, Reminders, Drive and Photos"
  homepage "https://thomascrouzet.github.io/icloud-mcp/"

  livecheck do
    url :url
    strategy :github_latest
  end

  binary "icloud-mcp"
end
