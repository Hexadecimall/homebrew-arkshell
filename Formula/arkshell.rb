class Arkshell < Formula
  desc "Interactive shell blending bash, zsh, fish, and nushell ideas, in C++20"
  homepage "https://github.com/Hexadecimall/arkshell"
  url "https://github.com/Hexadecimall/arkshell/archive/refs/tags/v0.7.5.tar.gz"
  sha256 "09b8a26a358c2f4a0be65cceebeede595a45f3d14dbc0fb8e3a4ded99a87b805"
  license "MIT"
  head "https://github.com/Hexadecimall/arkshell.git", branch: "main"

  def install
    # `make` builds both ark and the bundled pistin editor.
    system "make"
    bin.install "ark"
    bin.install "pistin"
    bin.install "assh"
    bin.install_symlink "ark" => "arky" # editor front-end (argv[0] dispatch)
  end

  def caveats
    <<~EOS
      To use ark as your login shell:
        echo #{opt_bin}/ark | sudo tee -a /etc/shells
        chsh -s #{opt_bin}/ark

      On first interactive run ark writes a fully commented ~/.config/ark/ark.config.
      `assh <host>` runs ark over SSH with nothing installed on the remote.
    EOS
  end

  test do
    assert_equal "hi", shell_output("#{bin}/ark -c 'echo hi'").strip
    assert_equal "HELLO", shell_output("#{bin}/ark -c 'echo hello | tr a-z A-Z'").strip
  end
end
