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
      url "https://github.com/elcuaderno/daftar-linux/releases/download/v0.39.7/daftar-cli-0.39.7-aarch64-apple-darwin.tar.gz"
      sha256 "5dd97af4b41a801eb2faa6bcd3e9c2ad44008e848db5d70480269c43599da04b"
    end
    on_intel do
      url "https://github.com/elcuaderno/daftar-linux/releases/download/v0.39.7/daftar-cli-0.39.7-x86_64-apple-darwin.tar.gz"
      sha256 "fdd92500c697c6753765293adbcc8685a877967353c9fdd29be549883389e3f8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/elcuaderno/daftar-linux/releases/download/v0.39.7/daftar-cli-0.39.7-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "998ce5a8e69e5f430e542413c4d04fabeafbce6b1b8f77ad3d16bb0c769568a9"
    end
    on_intel do
      url "https://github.com/elcuaderno/daftar-linux/releases/download/v0.39.7/daftar-cli-0.39.7-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5f5f98cb08a9729dacf9dbbab3f9d631446b98ceef9cfa8c490f0afd3ca727aa"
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
