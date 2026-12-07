class KassiberCli < Formula
  desc "Local-first Bitcoin accounting CLI"
  homepage "https://github.com/bitcoinaustria/kassiber"
  version "1.0.0-alpha.2"
  license "MIT"

  on_macos do
    # Homebrew must not rewrite the Developer ID-sealed runtime or metadata.
    preserve_rpath
    skip_clean "libexec/Kassiber.app"
    on_arm do
      url "https://github.com/bitcoinaustria/kassiber/releases/download/v#{version}/kassiber-cli-macos-arm64.tar.gz"
      sha256 "04561e53d4fec96c7955bbbcb75683c14bd58e3d37bd2d1f87b1f0074faaf9bb"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/bitcoinaustria/kassiber/releases/download/v#{version}/kassiber-cli-linux-x64.tar.gz"
      sha256 "bc58e4561f3f74f388d96bea16c814836ffd1b4d40fa498973ce0493f74a2dd4"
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
