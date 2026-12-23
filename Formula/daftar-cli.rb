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
      url "https://github.com/elcuaderno/daftar-linux/releases/download/v0.43.0/daftar-cli-0.43.0-aarch64-apple-darwin.tar.gz"
      sha256 "24b4e50d0056712a4a85c1780b56517132706e997e9eceefb67559e242dffb74"
    end
    on_intel do
      url "https://github.com/elcuaderno/daftar-linux/releases/download/v0.43.0/daftar-cli-0.43.0-x86_64-apple-darwin.tar.gz"
      sha256 "d782585b68ed6385f9d6168cf9bfd884753231e6a16ac279eef696a08e846167"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/elcuaderno/daftar-linux/releases/download/v0.43.0/daftar-cli-0.43.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6d14e70e64332a23fcc12c417fe6f1cd16a5125f757203b26007dfb2bf6dca0a"
    end
    on_intel do
      url "https://github.com/elcuaderno/daftar-linux/releases/download/v0.43.0/daftar-cli-0.43.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "926fcf1aebc6ec2f852526c800387550b5fd7204d157fd2cbb586af2cb286d11"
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
