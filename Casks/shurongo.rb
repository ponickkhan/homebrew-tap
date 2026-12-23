cask "shurongo" do
  version "0.1.1,19"
  sha256 "607017f68148cec3e3e2d8adea66971ede218e70bdbeaf18ea6cb5e44da960ab"

  url "https://github.com/ponickkhan/Shurongo/releases/download/v0.1.1-beta.17/Shurongo-0.1.1-beta.17-macOS-universal.zip"
  name "Shurongo"
  desc "SSH client with SFTP, Amazon S3 and port forwarding"
  homepage "https://ponickkhan.github.io/Shurongo/"

  auto_updates true
  depends_on macos: :sonoma

  app "Shurongo.app"

  zap trash: [
    "~/Library/Application Support/Shurongo/Activity",
    "~/Library/Preferences/local.shurongo.workspace.plist",
  ]

  caveats <<~EOS
    Shurongo is ad hoc signed and has not been notarized by Apple.
    First, open Shurongo from Applications. If macOS can't verify the
    developer and you trust this copy, choose
      System Settings → Privacy & Security → Open Anyway
    next to Shurongo and confirm when prompted.
    Stop if macOS reports malware or damage.
  EOS
end
