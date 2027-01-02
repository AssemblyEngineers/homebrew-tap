class Ae < Formula
  desc "Compile designs into reviewable Minecraft world edits"
  homepage "https://assemblyengine.org"
  # Without this line Homebrew reads the 64 in "arm64" as the version.
  version "0.7.0"
  license "Apache-2.0"

  livecheck do
    url "https://github.com/AssemblyEngineers/assembly-engine"
    regex(/^ae[._-]v?(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  on_macos do
    on_arm do
      url "https://github.com/AssemblyEngineers/assembly-engine/releases/download/ae-#{version}/ae-#{version}-macos-arm64.tar.gz"
      sha256 "3891eed662ba688bab2c1a2380cd7133346e4beb2465bb670cb3aa9c4cb37204"
    end
    on_intel do
      url "https://github.com/AssemblyEngineers/assembly-engine/releases/download/ae-#{version}/ae-#{version}-macos-x64.tar.gz"
      sha256 "2335d11b492d1b1dbd6e6890eac857c7e268ff1d2ffd0bca81b1525452bedd80"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/AssemblyEngineers/assembly-engine/releases/download/ae-#{version}/ae-#{version}-linux-arm64.tar.gz"
      sha256 "c52c4ec603647330e0850567515621b28c11c524e6d85bad7fd41fd531f6a90e"
    end
    on_intel do
      url "https://github.com/AssemblyEngineers/assembly-engine/releases/download/ae-#{version}/ae-#{version}-linux-x64.tar.gz"
      sha256 "26d305dc46ff846e9c176f660a0c7a216b2419fe3bd766d25be3c8d7dc92e969"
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
