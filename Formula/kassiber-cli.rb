class KassiberCli < Formula
  desc "Local-first Bitcoin accounting CLI"
  homepage "https://github.com/bitcoinaustria/kassiber"
  version "1.0.0-alpha.4"
  license "MIT"

  on_macos do
    # Homebrew must not rewrite the Developer ID-sealed runtime or metadata.
    preserve_rpath
    skip_clean "libexec/Kassiber.app"
    on_arm do
      url "https://github.com/bitcoinaustria/kassiber/releases/download/v#{version}/kassiber-cli-macos-arm64.tar.gz"
      sha256 "f8e202520691492a98ae9e25de73a9e9d5993eb3a778c6df2aa2a1a2d3311b6e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/bitcoinaustria/kassiber/releases/download/v#{version}/kassiber-cli-linux-x64.tar.gz"
      sha256 "87225eba59e32be1faf0b75316af63dbd6df44e8d251e678099e35e74bb52295"
    end
  end

  def install
    if OS.mac?
      # Keep the notarized bundle intact; its launcher resolves symlinks.
      libexec.install "Kassiber.app"
      (bin/"kassiber").write_env_script libexec/"Kassiber.app/Contents/Resources/bin/kassiber",
                                       KASSIBER_HOMEBREW_PACKAGE: "formula"
    else
      bin.install "kassiber"
    end
  end

  # Formulae cannot declare conflicts with casks, so the overlap is surfaced
  # as user guidance only, mirroring the cask-side caveat.
  def caveats
    <<~EOS
      The Kassiber desktop cask ("bitcoinaustria/kassiber/kassiber") links its own
      `kassiber` command. Install either kassiber-cli or the desktop cask,
      not both.
    EOS
  end

  test do
    assert_match "Kassiber", shell_output("#{bin}/kassiber --version")
  end
end
