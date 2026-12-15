class KassiberCli < Formula
  desc "Local-first Bitcoin accounting CLI"
  homepage "https://github.com/bitcoinaustria/kassiber"
  version "1.0.0-alpha.6"
  license "MIT"

  on_macos do
    # Homebrew must not rewrite the Developer ID-sealed runtime or metadata.
    preserve_rpath
    skip_clean "libexec/Kassiber.app"
    on_arm do
      url "https://github.com/bitcoinaustria/kassiber/releases/download/v#{version}/kassiber-cli-macos-arm64.tar.gz"
      sha256 "78dd9f9707e20c2f3387563a0865053ba8201633aa69d381f8274f408fda2229"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/bitcoinaustria/kassiber/releases/download/v#{version}/kassiber-cli-linux-x64.tar.gz"
      sha256 "f92b6a26ddd72de1093f24d617f43a3a11e0cd3b95223cba1f990c782dc62eb4"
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
