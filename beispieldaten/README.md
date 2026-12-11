# Beispieldaten

Erfundene Daten für die ersten Issues mit festen Beispieldaten – keine echten Wohnungen, Personen oder Fotos.

- `produkt-1/` – Grundriss & Einrichtungsberatung: `wohnung.json` (Wohnung, Räume, Möbel mit Maßen, Beratungstermine), `grundriss.svg` (eingerichteter 2D-Grundriss, jedes Möbel mit `id="moebel-…"` und `data-masse`).
- `produkt-3/` – Outfit aus dem eigenen Schrank: `kleiderschrank.json` (zehn Teile, Anlässe, Regel, Text am Höhepunkt), `bilder/` (zehn KI-generierte Produktfotos, je eins pro Teil, Dateiname wie die `id`).

Claude kopiert, was die App braucht, nach `src/` oder `public/`. Dieser Ordner bleibt, wie er ist.
