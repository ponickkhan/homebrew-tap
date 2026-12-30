cask "shurongo" do
  version "0.1.1,22"
  sha256 "ce735ae85ef16e815a1e3b2bcfc4c5caf25d1f3a6f783dccd2f131b363a317ab"

  url "https://github.com/ponickkhan/Shurongo/releases/download/v0.1.1-beta.20/Shurongo-0.1.1-beta.20-macOS-universal.zip"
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
