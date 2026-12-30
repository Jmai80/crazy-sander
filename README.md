# Crazy Surfer

Ett 3D-löparspel för webbläsaren där Sander springer genom en färgglad stad, samlar mynt och undviker hinder.

## Spela

Öppna `index.html` i en webbläsare. Spelet fungerar på dator, mobil och surfplatta.

**Styrning**

- Mobil/surfplatta: svep åt sidan för att byta fil, svep upp eller tryck för att hoppa, svep ner för att glida.
- Dator: piltangenter eller WASD, mellanslag hoppar, P pausar.

**Power-ups**

- Magnet: drar till sig mynt.
- Superskor: jättehopp, upp på bussarnas tak.
- Broccoli: dubbla poäng (och ännu större frisyr).

## Teknik

En enda HTML-fil. 3D-grafiken görs med [Three.js](https://threejs.org/) (r128 från cdnjs), och ljud och musik skapas direkt med Web Audio API. Inga bild- eller ljudfiler behövs.

Vill du lägga ut spelet på nätet kan du slå på GitHub Pages för repot (Settings → Pages → branch `main`).

## Topplista

Efter varje runda kan man spara sitt resultat med ett namn. Knappen **Topplista** på startskärmen visar de tio bästa. Bara resultat som når topp 25 sparas.

Resultaten sparas i Supabase-projektet *cityguess*, i tabellen `crazysander_highscores` (se `supabase/crazysander_highscores.sql`). Alla kan läsa och spara, men ingen kan ändra eller ta bort rader. Tabellen stoppar poäng som inte går att nå på den tid rundan tog. Vill du rensa listan gör du det i Supabase under Table Editor.

