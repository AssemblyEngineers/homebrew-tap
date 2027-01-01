class Ae < Formula
  desc "Compile designs into reviewable Minecraft world edits"
  homepage "https://assemblyengine.org"
  # Without this line Homebrew reads the 64 in "arm64" as the version.
  version "0.6.0"
  license "Apache-2.0"

  livecheck do
    url "https://github.com/AssemblyEngineers/assembly-engine"
    regex(/^ae[._-]v?(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  on_macos do
    on_arm do
      url "https://github.com/AssemblyEngineers/assembly-engine/releases/download/ae-#{version}/ae-#{version}-macos-arm64.tar.gz"
      sha256 "b444e020306f1008616e1cd0b42288e2a03b2a4eaa20894223cd90ae6fd7911b"
    end
    on_intel do
      url "https://github.com/AssemblyEngineers/assembly-engine/releases/download/ae-#{version}/ae-#{version}-macos-x64.tar.gz"
      sha256 "32467d89e2e773d2e1796166c89084c9957163bfcd9976f1ea1e5bf14228133e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/AssemblyEngineers/assembly-engine/releases/download/ae-#{version}/ae-#{version}-linux-arm64.tar.gz"
      sha256 "e524272497b769abde3dc7731c10eb74ce27153a8bd72a9b7b5f404dc14d9790"
    end
    on_intel do
      url "https://github.com/AssemblyEngineers/assembly-engine/releases/download/ae-#{version}/ae-#{version}-linux-x64.tar.gz"
      sha256 "ba6095c356e55a88c08791e079a5bb4d1cf575da8d35357ac141b32aea7dac89"
    end
  end

  # The package carries its own signed Java, whose libraries find each other through @rpath.
  preserve_rpath

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"ae"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ae --version")
  end
end
