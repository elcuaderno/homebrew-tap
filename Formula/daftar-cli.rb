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
      url "https://github.com/elcuaderno/daftar-linux/releases/download/v0.45.0/daftar-cli-0.45.0-aarch64-apple-darwin.tar.gz"
      sha256 "c6eaf55bff228f8f91615e4514a30a4dbf80e4adfa4c99ed6d1c0d05ae21fb2e"
    end
    on_intel do
      url "https://github.com/elcuaderno/daftar-linux/releases/download/v0.45.0/daftar-cli-0.45.0-x86_64-apple-darwin.tar.gz"
      sha256 "15afcf901373fe9b4bd0fd80990b2d614a049cf671c51e4bcd5e725508963538"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/elcuaderno/daftar-linux/releases/download/v0.45.0/daftar-cli-0.45.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "36669e507b908fb4b1f9457d16917da3265fb19c68b40e8ae7eceee8817e97bc"
    end
    on_intel do
      url "https://github.com/elcuaderno/daftar-linux/releases/download/v0.45.0/daftar-cli-0.45.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e53ba283e3084ee58e615713b59d6342f99b9123bd2d32e9189fb13065bfce69"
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
