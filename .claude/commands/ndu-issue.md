---
description: Ein Issue aus Linear umsetzen – Plan zeigen, nach „Okay“ bauen bis zum Pull Request mit Vorschau-Link (nach docs/INNOLAB.md)
argument-hint: "[Kennung, z. B. INN-5]"
---

Setz das Issue $ARGUMENTS um – genau nach `docs/INNOLAB.md`. Die Regeln dort gelten vollständig; hier nur der Ablauf zum Mitlesen.

Fehlt eine Kennung, frag danach und warte. Wähl nie selbst ein Issue.

1. **Vorab** (INNOLAB.md, „Vorab, bevor du planst“): `main`, sauber, `git pull`; Modell nennen; Issue und Projektbeschreibung über den Linear-MCP lesen; bei Speichern den Supabase-MCP prüfen; keine neuen externen Dienste ohne Eintrag in `docs/ENTSCHEIDUNGEN.md`.
2. Steht im Issue unter „Akzeptanzkriterien“ noch „folgt“ oder nichts, schreib die Kriterien zuerst: den Normalfall als „Gegeben … wenn … dann …“ mit echten Werten und mindestens einen, höchstens drei „Was wäre, wenn“, ohne ein Wort zur Technik. Wo das Issue einen Wert offen lässt, wähl einen und markier ihn mit „Annahme:“. Zeig die Kriterien über dem Plan; sie zählen nicht zu den sechs Zeilen. Nach „Okay“ ersetzt du im Issue nur den Abschnitt „Akzeptanzkriterien“ – die Zeile „Entwurf:“ und der Rest bleiben –, dann baust du. **Plan**, höchstens sechs Zeilen: welche Screens, welche Knöpfe, wie du jedes Akzeptanzkriterium belegst, offene Fragen. Steht im Issue eine Zeile `Entwurf:` (oder ein Link in den Argumenten), lies den Entwurf zuerst – Figma über den Figma-MCP, Claude Design mit dem Artifact-Werkzeug. Zeigt ein Screen Inhalte, für die es in der App noch keinen Weg gibt, lies vor dem Plan `beispieldaten/README.md` und die JSON-Datei deines Produkts. Eine der sechs Zeilen heißt dann „Beispieldaten:“ und nennt die Dateien, die du nimmst – oder „Beispieldaten: keine“. Gibt es für dein Produkt keinen Ordner, frag, statt Daten zu erfinden oder die eines anderen Produkts zu nehmen. **Dann warte auf „Okay“.**
3. Nach „Okay“ (INNOLAB.md, „Nach ‚Okay‘ zum Plan“): In Progress, Branch, bauen, Belege je Kriterium und je Zeile der Definition of Done, Prüfung bei Login/Datenbank/Formular, Commit ohne Secrets, Push, Pull Request, In Review mit Kommentar.
4. Zum Schluss, in einfachen Worten:
   - die lokale Adresse und die Vorschau-Adresse von Vercel,
   - je Akzeptanzkriterium, was die Person in der Vorschau sehen soll,
   - der Satz: „Prüf die Vorschau im Browser (Handy-Ansicht: ⌥⌘I, dann ⇧⌘M). Passt alles: /ndu-merge. Sonst sag mir in deinen Worten, was anders sein soll – sonst ändere ich nichts.“

Nicht mergen. Kein nächstes Issue beginnen.
