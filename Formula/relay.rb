class Relay < Formula
  include Language::Python::Virtualenv

  desc "Connect Codex and Claude Code for local implementation and review"
  homepage "https://github.com/umeirelles/relay"
  url "https://github.com/umeirelles/relay/archive/3876aab576f9c25944c8f8f30665449652f39210.tar.gz"
  version "0.5.0"
  sha256 "89dd4e148ff2c4d2574cbbb7a2528cd38c45f709878178bd08a63efe15f18c3d"

  depends_on "git"
  depends_on "python@3.15"

  def install
    # macOS resolves sys.executable into the versioned Cellar. Hooks outlive upgrades.
    inreplace "relay/hook_config.py", "sys.executable", %Q("#{opt_libexec}/bin/python")
    venv = virtualenv_create(libexec, "python3.15", system_site_packages: false)
    venv.site_packages.install "relay"

    (bin/"relay").write <<~SH
      #!/bin/sh
      exec "#{opt_libexec}/bin/python" -I -B -m relay "$@"
    SH
  end

  test do
    # The offline demo clears the environment required by Homebrew's Git shim.
    ENV.prepend_path "PATH", formula_opt_bin("git")
    assert_match "Relay #{version}", shell_output("#{bin}/relay --version")
    assert_match "APPROVED", shell_output("#{bin}/relay demo --fast")

    system "git", "init", "-q"
    system bin/"relay", "hooks", "install"
    assert_match "#{opt_libexec}/bin/python", (testpath/".codex/hooks.json").read
    system bin/"relay", "hooks", "remove"
    refute_path_exists testpath/".codex/hooks.json"
  end
end
