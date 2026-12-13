cask "shurongo" do
  version "0.1.0-beta.3"
  sha256 "fefc160127a7a31e32d910484402b9859962d0aadfad888bccc5ab956e996f04"

  url "https://github.com/ponickkhan/Shurongo/releases/download/v#{version}/Shurongo-#{version}-macOS-universal.zip"
  name "Shurongo"
  desc "SSH client with SFTP, Amazon S3 and port forwarding"
  homepage "https://ponickkhan.github.io/Shurongo/"

  depends_on macos: :sonoma

  app "Shurongo.app"
end
