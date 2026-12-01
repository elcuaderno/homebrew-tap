class DaftarCli < Formula
  desc "Command-line tool for an Obsidian vault in a Git repository"
  homepage "https://github.com/parham-alvani/notes-linux"
  license "GPL-3.0-only"

  livecheck do
    url :homepage
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/parham-alvani/notes-linux/releases/download/v0.37.0/daftar-cli-0.37.0-aarch64-apple-darwin.tar.gz"
      sha256 "731855ea95ce58f2c92641b546d5c5dd894be11fb3ebf93bbb839a49214b456e"
    end
    on_intel do
      url "https://github.com/parham-alvani/notes-linux/releases/download/v0.37.0/daftar-cli-0.37.0-x86_64-apple-darwin.tar.gz"
      sha256 "2ab01a9c7936301f5e435e0013c600f9260866c6a75aa85b10dec2e8bd54b1fb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/parham-alvani/notes-linux/releases/download/v0.37.0/daftar-cli-0.37.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "36f2ac8398803138278264309cabf686aab45051e56bc620433c5e788a37191a"
    end
    on_intel do
      url "https://github.com/parham-alvani/notes-linux/releases/download/v0.37.0/daftar-cli-0.37.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "205bb91d9a0b881630c58b3d0435d969937a5a3428eb45f3b71eef0e84ae6b1a"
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
