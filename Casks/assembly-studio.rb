cask "assembly-studio" do
  version "0.6.0"
  sha256 "7ad3b245202be39e8a2cba8b9f66e35eabfdbf4a04cb59866b10dae88c5d40ba"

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
