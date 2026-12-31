cask "assembly-studio" do
  version "0.5.2"
  sha256 "8b11ae86c2ba3b92e3b2ca937c33e97f393270fadf2755f6e904a6e423f5a210"

  url "https://github.com/AssemblyEngineers/assembly-studio/releases/download/studio-#{version}/Assembly-Studio-#{version}-macos-arm64.dmg",
      verified: "github.com/AssemblyEngineers/assembly-studio/"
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
