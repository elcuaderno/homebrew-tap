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
      url "https://github.com/elcuaderno/daftar-linux/releases/download/v0.44.0/daftar-cli-0.44.0-aarch64-apple-darwin.tar.gz"
      sha256 "5d76cafb81924270207977383f101639c2b4d90db9df535e2f8b346c21ae646a"
    end
    on_intel do
      url "https://github.com/elcuaderno/daftar-linux/releases/download/v0.44.0/daftar-cli-0.44.0-x86_64-apple-darwin.tar.gz"
      sha256 "c9dc1e7692265469174c13c5ee6a3914202f660ee92286f3a5fffb5a8dcb78bd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/elcuaderno/daftar-linux/releases/download/v0.44.0/daftar-cli-0.44.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "79e3fb81a434c52b3a16e6a9152a3bccec668764141b4879ae03d9e339d49ac4"
    end
    on_intel do
      url "https://github.com/elcuaderno/daftar-linux/releases/download/v0.44.0/daftar-cli-0.44.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bd56728b0ef89357c2449db53131d2b711beef924bb5f4fda00ea92a95bbacf6"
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
