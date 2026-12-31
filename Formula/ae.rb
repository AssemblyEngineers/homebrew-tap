class Ae < Formula
  desc "Compile designs into reviewable Minecraft world edits"
  homepage "https://assemblyengine.org"
  # Without this line Homebrew reads the 64 in "arm64" as the version.
  version "0.5.2"
  license "Apache-2.0"

  livecheck do
    url "https://github.com/AssemblyEngineers/assembly-engine"
    regex(/^ae[._-]v?(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  on_macos do
    on_arm do
      url "https://github.com/AssemblyEngineers/assembly-engine/releases/download/ae-#{version}/ae-#{version}-macos-arm64.tar.gz"
      sha256 "04a276fd6044cc60e6961ba65b79de732bb3e52369b1796677493b18e662946f"
    end
    on_intel do
      url "https://github.com/AssemblyEngineers/assembly-engine/releases/download/ae-#{version}/ae-#{version}-macos-x64.tar.gz"
      sha256 "b1e95f2f7a61cc43f48fbc4936930ee4cc2866d894672543a792ead5da34fd6e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/AssemblyEngineers/assembly-engine/releases/download/ae-#{version}/ae-#{version}-linux-arm64.tar.gz"
      sha256 "8f0d06abdbc6cbdf02f3e20359926ecc8e456bc815fab3df6dd81dad1e84d9d2"
    end
    on_intel do
      url "https://github.com/AssemblyEngineers/assembly-engine/releases/download/ae-#{version}/ae-#{version}-linux-x64.tar.gz"
      sha256 "a56f3accf1122d4859d2dec49a5dcf4d288cc489751af90484624e5db57227b1"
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
