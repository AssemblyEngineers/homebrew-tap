cask "assembly-studio" do
  version "0.7.0"
  sha256 "1cc287c0aa745bd4dc357d85da21c5c0e6edd9a38e52eeb6c0d7480056c71787"

  url "https://github.com/AssemblyEngineers/assembly-studio/releases/download/studio-#{version}/Assembly-Studio-#{version}-macos-arm64.dmg"
  name "Assembly Studio"
  desc "Edit Assembly projects, preview changes in 3D and review plans"
  homepage "https://assemblyengine.org/"

  livecheck do
    url :url
    regex(/^studio[._-]v?(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Assembly Studio.app"

  zap trash: [
    "~/.config/assembly-studio",
    "~/Library/Logs/Assembly Studio",
    "~/Library/Preferences/org.assemblyengine.studio.plist",
    "~/Library/Saved Application State/org.assemblyengine.studio.savedState",
  ]
end
