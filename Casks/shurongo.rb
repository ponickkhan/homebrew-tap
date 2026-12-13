cask "shurongo" do
  version "0.1.0-beta.5"
  sha256 "2ad977797d6bfc08d71e16e1cc7320c25b4bc28e58ad95d858d223183aa65209"

  url "https://github.com/ponickkhan/Shurongo/releases/download/v#{version}/Shurongo-#{version}-macOS-universal.zip"
  name "Shurongo"
  desc "SSH client with SFTP, Amazon S3 and port forwarding"
  homepage "https://ponickkhan.github.io/Shurongo/"

  depends_on macos: :sonoma

  app "Shurongo.app"
end
