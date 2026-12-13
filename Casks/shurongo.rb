cask "shurongo" do
  version "0.1.0-beta.7"
  sha256 "15e6cca97eafc181f8b8afdd7b32db28baf55c649cd328a3ecd7c3e031b61a57"

  url "https://github.com/ponickkhan/Shurongo/releases/download/v#{version}/Shurongo-#{version}-macOS-universal.zip"
  name "Shurongo"
  desc "SSH client with SFTP, Amazon S3 and port forwarding"
  homepage "https://ponickkhan.github.io/Shurongo/"

  depends_on macos: :sonoma

  app "Shurongo.app"

  zap trash: [
    "~/Library/Application Support/Shurongo/Activity",
    "~/Library/Preferences/local.shurongo.workspace.plist",
  ]

  caveats <<~EOS
    Shurongo is ad hoc signed and has not been notarized by Apple.
    If macOS can't verify the developer, check that you trust this copy
    before choosing Open Anyway in System Settings > Privacy & Security.

    Alternatively, for a trusted copy in /Applications, this command
    removes quarantine from Shurongo and its contents.
      xattr -dr com.apple.quarantine /Applications/Shurongo.app
  EOS
end
