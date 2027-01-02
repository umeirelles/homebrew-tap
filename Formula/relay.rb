class Relay < Formula
  include Language::Python::Virtualenv

  desc "Link two Codex or Claude Code chats in Herdr"
  homepage "https://github.com/umeirelles/relay"
  url "https://github.com/umeirelles/relay/archive/589aa716a2a23622172107f1f5d4bc97e4a8112d.tar.gz"
  version "0.5.1"
  sha256 "24c38bf9d8d705b20819846d48920926ca74e604209daa5bbcc90acf0577ba77"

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

  def caveats
    <<~EOS
      Run relay in a Git checkout with two Codex or Claude Code chats in Herdr.
      Pick the reviewer first, then the implementer.

      If you installed 0.5.0 hooks, disconnect first. In each affected checkout,
      run relay remove, then relay to install the new hooks. Reopen the chats.
    EOS
  end

  test do
    ENV.prepend_path "PATH", formula_opt_bin("git")
    assert_match "Relay #{version}", shell_output("#{bin}/relay --version")
    assert_match "REVIEWER IMPLEMENTER", shell_output("#{bin}/relay --help")

    # Exercise the installed hook paths without a terminal, Herdr or live agents.
    system "git", "init", "-q"
    system opt_libexec/"bin/python", "-I", "-B", "-c", <<~PYTHON
      from pathlib import Path
      from relay.hook_config import configure

      home = Path(".git/relay-05").resolve()
      home.mkdir()
      configure(home, "install")
    PYTHON
    assert_match "#{opt_libexec}/bin/python", (testpath/".codex/hooks.json").read
    assert_match "#{opt_libexec}/bin/python", (testpath/".claude/settings.local.json").read
    system bin/"relay", "remove"
    refute_path_exists testpath/".codex/hooks.json"
    refute_path_exists testpath/".claude/settings.local.json"
  end
end
