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
      url "https://github.com/elcuaderno/daftar-linux/releases/download/v0.39.5/daftar-cli-0.39.5-aarch64-apple-darwin.tar.gz"
      sha256 "a1f72929bd253e97a10f2147cde1cf22a3daa9b66e917a131355da768dfb32b7"
    end
    on_intel do
      url "https://github.com/elcuaderno/daftar-linux/releases/download/v0.39.5/daftar-cli-0.39.5-x86_64-apple-darwin.tar.gz"
      sha256 "1a18045a76ae24ce8cb7f3749f892ba87fa848ce677d3fd3008f6b1f2765ffc4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/elcuaderno/daftar-linux/releases/download/v0.39.5/daftar-cli-0.39.5-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "bf73335363a5c5f24a05a5f58e47f40ef5a56e036086e812efb8672fea0b9397"
    end
    on_intel do
      url "https://github.com/elcuaderno/daftar-linux/releases/download/v0.39.5/daftar-cli-0.39.5-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5d5e66577ad029653a705ac849b30a3c0efcccc791b4881a3048499cd5b2a9cd"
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
