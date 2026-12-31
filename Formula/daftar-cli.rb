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
      url "https://github.com/elcuaderno/daftar-linux/releases/download/v0.46.0/daftar-cli-0.46.0-aarch64-apple-darwin.tar.gz"
      sha256 "1c11ac15e01379a4092caaa64328ba2625fe2f983e6b96e9df3efd527e320e32"
    end
    on_intel do
      url "https://github.com/elcuaderno/daftar-linux/releases/download/v0.46.0/daftar-cli-0.46.0-x86_64-apple-darwin.tar.gz"
      sha256 "8f387293118f9d5f1a7fcf7439ebb4815eeb097172e887502c8a94947fa09ff7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/elcuaderno/daftar-linux/releases/download/v0.46.0/daftar-cli-0.46.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1ed216c5edbd3c5a636c74dfd9a1b8ebc1049ebd3132ea1b57b40811b4d1048d"
    end
    on_intel do
      url "https://github.com/elcuaderno/daftar-linux/releases/download/v0.46.0/daftar-cli-0.46.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7cd6438ca65cc2b52fe4902a83be259f330dbf181f303d3e0d96c75b0a88cbe0"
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
