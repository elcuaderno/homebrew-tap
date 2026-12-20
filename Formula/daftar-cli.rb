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
      url "https://github.com/elcuaderno/daftar-linux/releases/download/v0.40.1/daftar-cli-0.40.1-aarch64-apple-darwin.tar.gz"
      sha256 "ff0ce869943c3a9095fd8ee719010670ab9b1a31407d67f87f262743909159f1"
    end
    on_intel do
      url "https://github.com/elcuaderno/daftar-linux/releases/download/v0.40.1/daftar-cli-0.40.1-x86_64-apple-darwin.tar.gz"
      sha256 "747c759c92933c2241e4b4a3c2a82b8e3fb19297842ea912c15f07d632d07652"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/elcuaderno/daftar-linux/releases/download/v0.40.1/daftar-cli-0.40.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "eee879fcf276dc00cb0fac65a0896e73f2625e0abeec8b9baa6168fdf1eb1e2a"
    end
    on_intel do
      url "https://github.com/elcuaderno/daftar-linux/releases/download/v0.40.1/daftar-cli-0.40.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "95ad6268022d8e2ab687f415cfe4e9b6ed039eff89a1678186fba5a8806852b6"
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
