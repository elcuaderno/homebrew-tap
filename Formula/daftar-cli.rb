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
      url "https://github.com/elcuaderno/daftar-linux/releases/download/v0.39.0/daftar-cli-0.39.0-aarch64-apple-darwin.tar.gz"
      sha256 "66789434ccf8a3da969c6a594a1cb741fc1760cdc8970446e5a9e211cd92c98c"
    end
    on_intel do
      url "https://github.com/elcuaderno/daftar-linux/releases/download/v0.39.0/daftar-cli-0.39.0-x86_64-apple-darwin.tar.gz"
      sha256 "91e0a1e80dea1d3e265d1c67d0695274705a711a70515a6f87434953ba331f23"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/elcuaderno/daftar-linux/releases/download/v0.39.0/daftar-cli-0.39.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5116c82d4dca10d388f5378020ced8c707b0291be352ef777a172093c133a5e3"
    end
    on_intel do
      url "https://github.com/elcuaderno/daftar-linux/releases/download/v0.39.0/daftar-cli-0.39.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9b582f10cd759e856a8270a5fbf69fccffb0b8b265d33e3b0a2a07bc998ea3ce"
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
