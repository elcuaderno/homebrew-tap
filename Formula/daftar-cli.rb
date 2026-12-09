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
      url "https://github.com/elcuaderno/daftar-linux/releases/download/v0.39.1/daftar-cli-0.39.1-aarch64-apple-darwin.tar.gz"
      sha256 "78027ed9187f687e8a63e7176b53d9120b3458d24f8e73a712f92bab72b5843b"
    end
    on_intel do
      url "https://github.com/elcuaderno/daftar-linux/releases/download/v0.39.1/daftar-cli-0.39.1-x86_64-apple-darwin.tar.gz"
      sha256 "5ad9ced2eba8376a0a9b0415b940f269d90d10390f4121a96c67d2f3c849d861"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/elcuaderno/daftar-linux/releases/download/v0.39.1/daftar-cli-0.39.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4279194a180e3ae7922bf03a74196593dd338a6a9475f302dc7417aa13f49b7b"
    end
    on_intel do
      url "https://github.com/elcuaderno/daftar-linux/releases/download/v0.39.1/daftar-cli-0.39.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3dbdd36dbbaf2bb9b57bb03b500e88dfa6a5a1e137feb88ac7d88fa8c7846d99"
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
