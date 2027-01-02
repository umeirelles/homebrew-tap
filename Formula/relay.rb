class Relay < Formula
  include Language::Python::Virtualenv

  desc "Link two Codex or Claude Code chats in a Git checkout"
  homepage "https://github.com/umeirelles/relay"
  url "https://github.com/umeirelles/relay/archive/01a3c6d5f07fa6786cad84896c1cf369cd01fa02.tar.gz"
  version "0.6.1"
  sha256 "74c95c211355095e289f66031d3325dda38c91533f8b8bae5c99fb9b4a4d115a"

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
      Run relay at each Git project root to configure local hooks.
      Open or resume two Codex or Claude Code chats in the same checkout.
      Pick the reviewer first, then the implementer.
      Run relay log in that checkout to inspect delivery and pause reasons.

      To replace 0.5.x hooks, disconnect the old pair and run relay remove
      in that checkout, then run relay to configure the new hooks.
    EOS
  end

  test do
    ENV.prepend_path "PATH", formula_opt_bin("git")
    assert_match "Relay #{version}", shell_output("#{bin}/relay --version")
    assert_match "REVIEWER IMPLEMENTER", shell_output("#{bin}/relay --help")

    # Exercise the installed hook paths without live agents.
    system "git", "init", "-q"
    assert_match "No Relay events", shell_output("#{bin}/relay log")
    refute_path_exists testpath/".git/relay-05"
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
