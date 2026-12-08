class DaftarCli < Formula
  desc "Command-line tool for an Obsidian vault in a Git repository"
  homepage "https://github.com/elcuaderno/daftar-linux"
  license "GPL-3.0-only"

  livecheck do
    url :homepage
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/elcuaderno/daftar-linux/releases/download/v0.37.2/daftar-cli-0.37.2-aarch64-apple-darwin.tar.gz"
      sha256 "ab0bc007f06c26f810ced9753dc5413738313815b7899fcc88c9cc28e6e826c6"
    end
    on_intel do
      url "https://github.com/elcuaderno/daftar-linux/releases/download/v0.37.2/daftar-cli-0.37.2-x86_64-apple-darwin.tar.gz"
      sha256 "1a615a125f8b9991dcb3cf8b37a0f3e4c9d492227ef22daf56555b06a05bdb56"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/elcuaderno/daftar-linux/releases/download/v0.37.2/daftar-cli-0.37.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2718f21786edb04feda09cc829878018451f3f3837d1bff1a044ff0d4006640d"
    end
    on_intel do
      url "https://github.com/elcuaderno/daftar-linux/releases/download/v0.37.2/daftar-cli-0.37.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "536c86f0199769ed2c2e314ccf325afd0159bc266d80318a5f34f5e0dbc94818"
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
