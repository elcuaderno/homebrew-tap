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
      url "https://github.com/elcuaderno/daftar-linux/releases/download/v0.39.6/daftar-cli-0.39.6-aarch64-apple-darwin.tar.gz"
      sha256 "d60caf3825614cc7fb83afba66e083c8ce432afb07fc963261216fc0e3571ea5"
    end
    on_intel do
      url "https://github.com/elcuaderno/daftar-linux/releases/download/v0.39.6/daftar-cli-0.39.6-x86_64-apple-darwin.tar.gz"
      sha256 "670c0e02ff7a75a2a0d0a920b12bc5f6985bb7ef5d090d727e88d26a51f139eb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/elcuaderno/daftar-linux/releases/download/v0.39.6/daftar-cli-0.39.6-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "edcb7c93b195576c1e0803b4829b01fafd153763b574cf0bceece3ae2122ecb3"
    end
    on_intel do
      url "https://github.com/elcuaderno/daftar-linux/releases/download/v0.39.6/daftar-cli-0.39.6-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "33aa5b8aec70cd3a7742963950db0922fcdfb99d31703c1e0778b3f72cc54208"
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
