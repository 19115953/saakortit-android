# Muutokset / Changelog

## 0.8.0 – 2026-12-26

- **Lumensyvyys:** talvella havaintorivin alussa näkyy lumen syvyys, esim. ”lumi 35 cm ·
  Havainto 21:50 · Sodankylä Tähtelä”. Se tulee lähimmältä asemalta, joka mittaa lunta (kaikki
  eivät mittaa). Kun maassa ei ole lunta, sitä ei näytetä. Ilman verkkoa se jää pois, kuten
  muutkin havainnot.

*Snow depth: in winter the observation line starts with the snow depth, e.g. "lumi 35 cm", from
the nearest station that measures snow (not all do). Not shown when there is no snow on the
ground, or while offline.*

## 0.7.0 – 2026-12-05

- **Ilman verkkoa:** nykyhetken nuoli kääntyy nyt, vaikka puhelin olisi ilman verkkoa. Widget
  piirretään uudelleen 5 minuutin välein, eikä se enää odota uusia säätietoja.
- Kun yhteyttä Ilmatieteen laitokseen ei ole ollut 5 minuuttiin, lämpötilan paikalla on **?**,
  tuulinuoli ja tuntuu-lämpötila jäävät pois, ja alarivillä lukee ”Ei yhteyttä klo … alkaen”.
  Kun verkko palaa, tiedot haetaan heti.

*Offline: the now arrow keeps turning (redrawn every 5 minutes without the network). After 5
minutes without a connection to FMI the temperature is shown as "?", and the wind arrow and
feels-like temperature are hidden. Data is fetched again as soon as the network is back.*

## 0.6.2 – 2026-12-04

- **Korjaus:** kellon sauma (kapea tyhjä sektori, jossa on 12 tunnin loppuaika) oli tasatunnin
  jälkeen nuolen *edellä*, esim. klo 18.10 kohdassa 6.30. FMI:n ennuste alkoi vasta seuraavasta
  tasatunnista. Nyt ennuste haetaan kuluvasta tunnista alkaen, ja sauma on aina nuolen takana.

*Fix: after the full hour the clock's seam (the narrow empty sector with the end time) sat ahead
of the now arrow, e.g. at 6.30 at 18.10, because FMI's forecast started from the next hour. The
forecast is now fetched from the current hour and the seam is always behind the arrow.*

## 0.6.1 – 2026-11-29

- **Korjaus:** juuri ennen keskipäivää (esim. su klo 11.36) kellon klo 12:n kohdalla näkyi
  seuraavan yön kuu ja huomisen päivän nimi. Nyt siinä on tämän päivän aurinko; kuu vaihtuu
  vasta, kun keskipäivä on ohitettu. Sama keskiyön kohdalla.

*Fix: just before noon the 12 o'clock mark showed the next midnight's moon and tomorrow's name;
it now shows today's sun and switches only once noon has passed (same for midnight).*

## 0.6.0 – 2026-11-28

- **Tuuli sääkelloon:** keskikiekon ympärillä tuulinuoli, jonka varsi kulkee kiekon alla. Kärki
  osoittaa, minne seuraavien 12 tunnin tuuli puhaltaa (tuntien vektorikeskiarvo), ja pyrstön
  päässä on kuplassa keskituuli m/s. Väri kertoo voimakkuuden (turkoosi 8–13, violetti 14+),
  kääntyvä tuuli piirretään haaleana ja tyynellä (alle 2 m/s) kiekon ympärillä on kaksoisrengas.
- Kun tuulen pyrstö osuu saumaan, sauman kellonaika siirtyy hieman ulommas.

*Wind on the weather clock: a split arrow (shaft hidden under the centre disc) shows where the
12-hour wind blows, with the mean speed in a bubble on the tail; colour = strength, a turning wind
is fainter, calm (< 2 m/s) = a double ring.*

## 0.5.0 – 2026-11-28

- **Uusi sovellustunnus `fi.vartit.saakortit`.** Android pitää tätä uutena sovelluksena, joten
  **poista ensin vanha Sääkortit** (versiot 0.1.0–0.4.2) ja asenna tämä. Lisää widgetit sen jälkeen
  uudelleen. Muuten sama kuin 0.4.2.
- Napautuksen linkki menee osoitteeseen saa.vartit.fi.

*New application id `fi.vartit.saakortit`: Android treats it as a new app, so uninstall the old
Sääkortit (0.1.0–0.4.2) first, install this one and add the widgets again. Otherwise the same as 0.4.2.*

## 0.4.2 – 2026-11-28

- Sivuston uusi osoite on **saa.vartit.fi**: widgetin napautus ja ohjeteksti avaavat sen.

*The web page moved to saa.vartit.fi; the widget's tap link and help text use it.*

## 0.4.1 – 2026-11-28

- **Isompi kello:** kello ulottuu widgetin reunasta reunaan ja täyttää kuvansa kehää myöten,
  kuten vartit-widgetissä (noin 10 % isompi).
- **Päivät kellon alla:** vain päivän ylin lämpötila (kaksi lukua oli sekava), isompi symboli
  ja luku.

*Bigger clock (edge to edge, cropped to the rim). The day strip shows only the day's highest
temperature.*

## 0.4.0 – 2026-11-28

- **Seuraavat päivät kellon alla:** kun widget on korkeampi kuin kello tarvitsee, kellon
  alle tulevat seuraavat 3–4 päivää (huomisesta alkaen): päivä, symboli, ylin ja alin
  lämpötila. Koko widgetin alue on nyt käytössä.
- Läpinäkyvällä taustalla otsikon lämpötila on valkoinen, jotta se erottuu taustakuvasta.

*When the widget is taller than the clock needs, the next 3–4 days (from tomorrow) show under
the clock. With the transparent background the header temperature is white.*

## 0.3.0 – 2026-11-28

- **Palkkien väri liukuu nykyhetkestä ennusteeseen:** keskirenkaan kohdalla nykyisen
  lämpötilan väri, keskellä muutoksen suunta (oranssi lämpenee, sininen kylmenee), päässä
  ennustetun tunnin lämpötilan väri. Pakkasella lämpenevä palkki on siis sininen → oranssi →
  vaaleampi sininen: lämpenee, mutta pysyy pakkasella.
- **Taustan valinta** widgettiä lisättäessä (ja kynäkuvakkeesta): *Läpikuultava* (oletus,
  myös vanhoille widgeteille), *Peittävä* tai *Läpinäkyvä* (valkoinen teksti varjolla).

*Bars now shade from now to the forecast: the current temperature's colour at the ring, the
direction of change in the middle, and the forecast hour's colour at the end. New background
choice per widget: semi-transparent (default), solid, or transparent with white text.*

## 0.2.0 – 2026-11-28

- **Sääkello**, uusi oletusnäkymä: seuraavat 12 tuntia kellotauluna, kuten vartit.fi:n
  hintakello. Lämpötilat ovat kellotaulun numeroina ja sääsymbolit niiden sisäpuolella.
  Palkit näyttävät muutoksen nykyhetkestä: oranssi on lämpimämpi, sininen kylmempi.
  Yö ja päivä lasketaan auringon korkeudesta juuri widgetin paikalle. Klo 12:n kohdalla
  on aurinko tai kuu oikeassa vaiheessaan; kaamoksessa aurinko on horisontin alla, ja
  keskiyön auringon aikaan aurinko on horisontin yllä. Kapea sauma kertoo, mihin asti
  kello ulottuu. Tumma tila vaihtuu heti puhelimen teeman mukana.
- Isompi teksti kaikissa näkymissä; rivit käyttävät koko leveyden.

*New default view "Sääkello": the next 12 hours as a clock face, like vartit.fi's price
clock. Temperatures are the hour values, with the weather symbols inside them. Bars show
the change from now (orange warmer, blue colder). Day and night are computed for the
widget's own place. A sun or moon (real phase) sits at 12 o'clock, with polar night and
midnight sun handled, and a seam shows the end time. Bigger text in all views.*

## 0.1.0 – 2026-11-28

- Ensimmäinen versio. Widget, jolla on oma paikka ja näkymä (Nyt / Tunnit /
  3 päivää / 10 päivää), valitaan widgettiä lisättäessä. Lähimmän aseman havainto,
  Ilmatieteen laitoksen ennuste, tumma tila, rivimäärä mukautuu widgetin kokoon.

*First version. Each widget has its own place and view (now / hourly / 3 days /
10 days), chosen when it's added. Nearest station's observation, FMI forecast, dark
mode, and the number of rows adapts to the widget size.*
