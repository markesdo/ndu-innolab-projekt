---
description: Ein Issue aus Linear umsetzen – Plan zeigen, nach „Okay“ bauen bis zum Pull Request mit Vorschau-Link (nach docs/INNOLAB.md)
argument-hint: "[Kennung, z. B. INN-5] [optional: Link zum Entwurf aus Claude Design]"
---

Setz das Issue $ARGUMENTS um – genau nach `docs/INNOLAB.md`. Die Regeln dort gelten vollständig; hier nur der Ablauf zum Mitlesen.

Fehlt eine Kennung, frag danach und warte. Wähl nie selbst ein Issue.

1. **Vorab** (INNOLAB.md, „Vorab, bevor du planst“): `main`, sauber, `git pull`; Modell nennen; Issue und Projektbeschreibung über den Linear-MCP lesen; bei Speichern den Supabase-MCP prüfen; keine neuen externen Dienste ohne Eintrag in `docs/ENTSCHEIDUNGEN.md`.
2. **Plan**, höchstens sechs Zeilen: welche Screens, welche Knöpfe, wie du jedes Akzeptanzkriterium belegst, offene Fragen. Steht ein Link aus Claude Design in den Argumenten, lies ihn zuerst. **Dann warte auf „Okay“.**
3. Nach „Okay“ (INNOLAB.md, „Nach ‚Okay‘ zum Plan“): In Progress, Branch, bauen, Belege je Kriterium und je Zeile der Definition of Done, Prüfung bei Login/Datenbank/Formular, Commit ohne Secrets, Push, Pull Request, In Review mit Kommentar.
4. Zum Schluss, in einfachen Worten:
   - die lokale Adresse und die Vorschau-Adresse von Vercel,
   - je Akzeptanzkriterium, was die Person in der Vorschau sehen soll,
   - der Satz: „Prüf die Vorschau im Browser (für die Handy-Ansicht das Fenster schmal ziehen). Passt alles: /ndu-merge. Sonst sag mir in deinen Worten, was anders sein soll – sonst ändere ich nichts.“

Nicht mergen. Kein nächstes Issue beginnen.
