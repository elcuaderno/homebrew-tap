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
      url "https://github.com/elcuaderno/daftar-linux/releases/download/v0.41.0/daftar-cli-0.41.0-aarch64-apple-darwin.tar.gz"
      sha256 "49d6ec53caf953bc229fa57ed847afb41c5d23d8374b8cb3d710559614ad249a"
    end
    on_intel do
      url "https://github.com/elcuaderno/daftar-linux/releases/download/v0.41.0/daftar-cli-0.41.0-x86_64-apple-darwin.tar.gz"
      sha256 "5a3044081ea4a1b47b8a1afc101aa4c7101162bf5489110545d7ae2f133cd7ec"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/elcuaderno/daftar-linux/releases/download/v0.41.0/daftar-cli-0.41.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c0eafd8e7c0688e05f3556a973cf05948a38744ecad46bfcd607fd242aea0c3c"
    end
    on_intel do
      url "https://github.com/elcuaderno/daftar-linux/releases/download/v0.41.0/daftar-cli-0.41.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "863c689e5873c15f8d8345a332eb5b898bf38a28d86cd5b6c6da721d5907a0e0"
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
