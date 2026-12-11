#!/bin/bash
# Innolab-Vorlage: blockt wenige gefährliche Befehle, auch wenn die Rechte in settings.json sie erlauben.
# Claude Code ruft das vor jedem Bash-Befehl auf (PreToolUse); Exit 2 = Befehl wird nicht ausgeführt, die Meldung geht an Claude.
# Der Befehl wird wie von der Shell in Wörter zerlegt (Anführungszeichen entfernt) und an ; && || | getrennt geprüft.
exec /usr/bin/python3 -c '
import json, shlex, sys
def sperren(grund):
    print(f"Gesperrt in der Innolab-Vorlage: {grund}. Nicht umgehen – sag der Person, sie soll Markus fragen.", file=sys.stderr)
    sys.exit(2)
try:
    befehl = json.load(sys.stdin).get("tool_input", {}).get("command", "")
except Exception:
    sys.exit(0)
try:
    lex = shlex.shlex(befehl, posix=True, punctuation_chars=";&|()")
    lex.whitespace_split = True
    woerter = list(lex)
except ValueError:
    sperren("Befehl nicht lesbar (Anführungszeichen?)")
teile, akt = [], []
for w in woerter:
    if w and set(w) <= set(";&|()"):
        teile.append(akt); akt = []
    else:
        akt.append(w)
teile.append(akt)
for t in teile:
    while t and ("=" in t[0] and not t[0].startswith("-")):  # VAR=wert vorne
        t = t[1:]
    if not t:
        continue
    prog, args = t[0].rsplit("/", 1)[-1], t[1:]
    if prog == "git":
        # Optionen vor dem Unterbefehl überspringen (git -C ordner push ...)
        i = 0
        while i < len(args) and args[i].startswith("-"):
            i += 2 if args[i] in ("-C", "-c") else 1
        sub, rest = (args[i], args[i+1:]) if i < len(args) else ("", [])
        if sub == "push":
            for a in rest:
                if a in ("--force", "--force-with-lease", "--force-if-includes", "--delete", "--mirror", "--prune") or a.startswith("--force"):
                    sperren("Push mit --force oder Löschen auf GitHub")
                if a.startswith("-") and not a.startswith("--") and ("f" in a or "d" in a):
                    sperren("Push mit --force oder Löschen auf GitHub")
                if a.startswith("+") or a.startswith(":") or ":+" in a:
                    sperren("Push mit --force oder Löschen auf GitHub")
        if sub == "branch" and any(a == "-D" or (a.startswith("-") and not a.startswith("--") and "f" in a) or a == "--force" for a in rest):
            sperren("Branch erzwungen löschen")
        if sub == "reset" and "--hard" in rest:
            sperren("git reset --hard")
        if sub == "clean":
            sperren("git clean")
    if prog == "gh":
        if args[:2] == ["pr", "merge"] and any(a.startswith("--admin") for a in args):
            sperren("Merge mit --admin")
        if args[:1] == ["repo"] and len(args) > 1 and args[1] in ("delete", "archive", "rename", "edit"):
            sperren("Repo löschen oder umbauen")
        if args[:1] == ["api"] and any(a.upper() in ("DELETE", "-XDELETE", "--METHOD=DELETE") for a in args):
            sperren("Löschen über die GitHub-API")
    if prog == "vercel" or (prog == "npx" and args[:1] == ["vercel"]):
        va = args[1:] if prog == "npx" else args
        if any(a in ("remove", "rm", "domains", "dns", "teams", "certs", "alias") for a in va[:1]) or va[:2] in (["env", "rm"], ["env", "remove"], ["project", "rm"], ["project", "remove"]):
            sperren("Vercel-Projekt, Domains oder Variablen löschen")
sys.exit(0)
'
