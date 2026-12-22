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
      url "https://github.com/elcuaderno/daftar-linux/releases/download/v0.42.0/daftar-cli-0.42.0-aarch64-apple-darwin.tar.gz"
      sha256 "a4f62c2266fd841ca42b3a4bba902d9dd945b45cbe3684bbed9fde2fdbe1fe32"
    end
    on_intel do
      url "https://github.com/elcuaderno/daftar-linux/releases/download/v0.42.0/daftar-cli-0.42.0-x86_64-apple-darwin.tar.gz"
      sha256 "9ba4eb0561726585ceeb4c4aa497f6f1c823ca8187a6a381f67316d1632eabbd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/elcuaderno/daftar-linux/releases/download/v0.42.0/daftar-cli-0.42.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ef36646de63ec29ba311f16ea9aa2626766ea0454504ca709621f1b3586a789e"
    end
    on_intel do
      url "https://github.com/elcuaderno/daftar-linux/releases/download/v0.42.0/daftar-cli-0.42.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bf022a8c3025d47e97bd218165c9514571154fcb4f5c6dde9f1298f77529b4f7"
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
