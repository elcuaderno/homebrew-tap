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
      url "https://github.com/elcuaderno/daftar-linux/releases/download/v0.39.2/daftar-cli-0.39.2-aarch64-apple-darwin.tar.gz"
      sha256 "650039c24b2aa3a40d90099d08ba1a04b711aadb0a16c7c3d663b409012a193d"
    end
    on_intel do
      url "https://github.com/elcuaderno/daftar-linux/releases/download/v0.39.2/daftar-cli-0.39.2-x86_64-apple-darwin.tar.gz"
      sha256 "e9043b8ad575ed807be96c223d8c5b5e45356c0ff39bf7b40b12b28e72ef0613"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/elcuaderno/daftar-linux/releases/download/v0.39.2/daftar-cli-0.39.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2088f59547266457a7c50df4ab307f79f208632c7044dadaf8213291e795f9dd"
    end
    on_intel do
      url "https://github.com/elcuaderno/daftar-linux/releases/download/v0.39.2/daftar-cli-0.39.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a5441f2cec69a56343589f0ceea7aa6dfe607c7540b94be5ce32b18d20ae0319"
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
