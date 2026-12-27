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
      url "https://github.com/elcuaderno/daftar-linux/releases/download/v0.44.1/daftar-cli-0.44.1-aarch64-apple-darwin.tar.gz"
      sha256 "f13921aa68119d5969d1b7f98794b04f96dc5dc5f49bb0451d6df5a838aad831"
    end
    on_intel do
      url "https://github.com/elcuaderno/daftar-linux/releases/download/v0.44.1/daftar-cli-0.44.1-x86_64-apple-darwin.tar.gz"
      sha256 "7b32d2f54dca717ef56831877faac9da0c652e8baf1a998bf91062471e4fa260"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/elcuaderno/daftar-linux/releases/download/v0.44.1/daftar-cli-0.44.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "17f6ef52ad3083d0ca813c19ee2cf6a499b1a2b16ac99380b5f9a565db88659d"
    end
    on_intel do
      url "https://github.com/elcuaderno/daftar-linux/releases/download/v0.44.1/daftar-cli-0.44.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c140d8cae20d76a57ad1994ba47068c50285b4cddd79ad21519505b6f35502dd"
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
