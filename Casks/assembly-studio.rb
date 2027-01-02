cask "assembly-studio" do
  version "0.6.1"
  sha256 "c7edc2bfb2dbd3c6b4a09d85ca2a3ab4b61c04405a93cd563ce9364515877f36"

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
