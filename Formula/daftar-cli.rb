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
      url "https://github.com/elcuaderno/daftar-linux/releases/download/v0.39.4/daftar-cli-0.39.4-aarch64-apple-darwin.tar.gz"
      sha256 "d35e71d8bae93534f9fbebda5770bb3062c8bd8953290c65718257f01e0e6853"
    end
    on_intel do
      url "https://github.com/elcuaderno/daftar-linux/releases/download/v0.39.4/daftar-cli-0.39.4-x86_64-apple-darwin.tar.gz"
      sha256 "972a9ff7b32abe1992b85a1be74522280ef78a2358a8d9e89fb883d5aea68e3e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/elcuaderno/daftar-linux/releases/download/v0.39.4/daftar-cli-0.39.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3d59cabdee0521976df69678fd05e27ff9967bbb77ff3b61039a903d75b28b7d"
    end
    on_intel do
      url "https://github.com/elcuaderno/daftar-linux/releases/download/v0.39.4/daftar-cli-0.39.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f1d62219b64ec6977f7f97e30a3ef6d1e60ed7b9884951b21fd00616bd3e3848"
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
