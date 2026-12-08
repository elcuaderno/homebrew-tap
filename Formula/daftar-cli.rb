class DaftarCli < Formula
  desc "Command-line tool for an Obsidian vault in a Git repository"
  homepage "https://elcuaderno.github.io/"
  license "GPL-3.0-only"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/elcuaderno/daftar-linux/releases/download/v0.38.0/daftar-cli-0.38.0-aarch64-apple-darwin.tar.gz"
      sha256 "26fcab23c67c848cd9e342e09901ddc51a79b2baa8bba25a2b272ab13e0816bd"
    end
    on_intel do
      url "https://github.com/elcuaderno/daftar-linux/releases/download/v0.38.0/daftar-cli-0.38.0-x86_64-apple-darwin.tar.gz"
      sha256 "4eee9dd45609caac5c5e062331ab39895d0dea35bdebe80b121ccac9ef72ace0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/elcuaderno/daftar-linux/releases/download/v0.38.0/daftar-cli-0.38.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2b3a2be1ce44078875d30fe1dacffbead1f28debb8f1185b755dbd9afe3a9e84"
    end
    on_intel do
      url "https://github.com/elcuaderno/daftar-linux/releases/download/v0.38.0/daftar-cli-0.38.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a52d17a24e195c1e55a76bd2f6290cfc39c5ef25415cac496071abfbaa861c50"
    end
  end

  def install
    bin.install "daftar-cli"
    generate_completions_from_executable(bin/"daftar-cli", "completions")
    system bin/"daftar-cli", "man", "--dir", man1
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/daftar-cli --version")
    (testpath/"vault/.obsidian").mkpath
    (testpath/"vault/Inbox.md").write "- [ ] Water the plants\n"
    assert_match "Water the plants", shell_output("#{bin}/daftar-cli --vault #{testpath}/vault tasks")
  end
end
