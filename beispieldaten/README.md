# Beispieldaten

Erfundene Daten für die ersten Issues mit festen Beispieldaten – keine echten Wohnungen, Personen oder Fotos.

- `produkt-1/` – Grundriss & Einrichtungsberatung: `wohnung.json` (Wohnung, Räume, Möbel mit Maßen, Beratungstermine), `grundriss.svg` (eingerichteter 2D-Grundriss, jedes Möbel mit `id="moebel-…"` und `data-masse`).
- `produkt-3/` – Outfit aus dem eigenen Schrank: `kleiderschrank.json` (14 Teile einer Arbeitsgarderobe mit Kurznamen, von Hand zusammengestellte Vorschläge je Anlass, schon getragene Outfits, Text am Höhepunkt), `bilder/` (14 KI-generierte Produktfotos, Dateiname wie die `id`).

Claude kopiert, was die App braucht, nach `src/` oder `public/`. Dieser Ordner bleibt, wie er ist.
