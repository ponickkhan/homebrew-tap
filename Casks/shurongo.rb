cask "shurongo" do
  version "0.1.1,20"
  sha256 "e04a468a72726cd66192676741ce39b1900e0711084bb964719752ab137ce8c5"

  url "https://github.com/ponickkhan/Shurongo/releases/download/v0.1.1-beta.18/Shurongo-0.1.1-beta.18-macOS-universal.zip"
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
