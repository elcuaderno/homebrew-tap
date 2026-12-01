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
      url "https://github.com/parham-alvani/notes-linux/releases/download/v0.37.1/daftar-cli-0.37.1-aarch64-apple-darwin.tar.gz"
      sha256 "0c18a084a59d45cf7b8cb0725771d47f2ce1f16ce63f76d8f16b7757ba675454"
    end
    on_intel do
      url "https://github.com/parham-alvani/notes-linux/releases/download/v0.37.1/daftar-cli-0.37.1-x86_64-apple-darwin.tar.gz"
      sha256 "0652ba315f1437bc1890074226174dff155f651ea7b7838e62bb657f9a10f25e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/parham-alvani/notes-linux/releases/download/v0.37.1/daftar-cli-0.37.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "526b7ec8e013e2924cef0d7b4e721965fc9ddb93fcadb2a940d8e7a7b0cd2baa"
    end
    on_intel do
      url "https://github.com/parham-alvani/notes-linux/releases/download/v0.37.1/daftar-cli-0.37.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "45445ea9619ea25446b03720d5b0978e8dd4412ee6cfa0151902b2e7aa5757d5"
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
