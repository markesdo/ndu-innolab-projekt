#!/bin/bash
# Innolab-Vorlage: blockt wenige gefährliche Git-/GitHub-Befehle, auch wenn die Rechte in settings.json sie erlauben.
# Claude Code ruft das vor jedem Bash-Befehl auf (PreToolUse); Exit 2 = Befehl wird nicht ausgeführt, die Meldung geht an Claude.
eingabe=$(cat)
sperren() { echo "Gesperrt in der Innolab-Vorlage: $1. Nicht umgehen – sag der Person, sie soll Markus fragen." >&2; exit 2; }
if printf '%s' "$eingabe" | grep -qE 'git[^"]*push'; then
  printf '%s' "$eingabe" | grep -qE 'push[^"]*(--force|--delete|--mirror|--prune|[[:space:]]-[a-zA-Z]*[fd][a-zA-Z]*([[:space:]]|"|$)|[[:space:]]\+[^[:space:]"]|[[:space:]]:[^[:space:]"])' \
    && sperren "Push mit --force oder Löschen auf GitHub"
fi
printf '%s' "$eingabe" | grep -qE 'gh[^"]*pr[^"]*merge[^"]*--admin' && sperren "Merge mit --admin"
printf '%s' "$eingabe" | grep -qE 'gh[^"]*repo[^"]*(delete|archive|rename|edit)' && sperren "Repo löschen oder umbauen"
printf '%s' "$eingabe" | grep -qE 'git[^"]*branch[^"]*(-D|--delete[^"]*--force|-[a-zA-Z]*f)' && sperren "Branch erzwungen löschen"
printf '%s' "$eingabe" | grep -qE 'git[^"]*reset[^"]*--hard' && sperren "git reset --hard"
exit 0
