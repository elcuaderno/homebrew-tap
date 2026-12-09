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
      url "https://github.com/elcuaderno/daftar-linux/releases/download/v0.39.3/daftar-cli-0.39.3-aarch64-apple-darwin.tar.gz"
      sha256 "9920488338ddd8cc39995adfd130e7d7bd4682587507f2ed63bf521f48e4ad06"
    end
    on_intel do
      url "https://github.com/elcuaderno/daftar-linux/releases/download/v0.39.3/daftar-cli-0.39.3-x86_64-apple-darwin.tar.gz"
      sha256 "6628b7106c1eed65e8c8f37f35656648532bbca5ecd7d6eec8adac42f3723732"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/elcuaderno/daftar-linux/releases/download/v0.39.3/daftar-cli-0.39.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "49c242129bf9e406c4643746126e51262fb49c5c41bb9fdfc1b5848d58ccc8cb"
    end
    on_intel do
      url "https://github.com/elcuaderno/daftar-linux/releases/download/v0.39.3/daftar-cli-0.39.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b9a3fa32e40c73cb194388aaf0e7227e1078fe1f3f15ff2dd88d933e4c4d6752"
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
