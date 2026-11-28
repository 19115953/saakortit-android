# Sääkortit – sää aloitusnäytölle (Android)

Aloitusnäytön widget, joka näyttää yhden paikan sään: **sääkellona** (seuraavat 12 tuntia
kellotauluna), nyt, tunneittain, 3 tai 10 päivää. Jokaisella widgetillä on oma paikka ja näkymä, ja samalle paikalle voi
tehdä useita widgettejä (esim. tunnit ja 10 päivää). Sama sää kuin
[saa.vartit.fi](https://saa.vartit.fi):ssä. Tiedot tulevat **Ilmatieteen laitoksen
avoimesta datasta**: lähimmän sääaseman havainto ja meteorologin muokkaama ennuste.

Tämä repo on pelkkä **jakelukanava**: täältä ladataan valmis APK. Sovelluksen
lähdekoodi on erillisessä yksityisessä repossa.

> **Testiversio.** Sovellus ei ole Google Playssä. **Tämä ei ole Ilmatieteen laitoksen
> sovellus**, vaan sen avointa dataa käyttävä harrastusprojekti.
>
> **iPhonelle:** sama sääkello Scriptable-widgettinä: [saakortit-iphone](https://github.com/19115953/saakortit-iphone).

<img src="screenshots/samsung-saakello.png" width="340" alt="Sääkortti-widget Samsung-puhelimessa: Joensuu −2,9°, läpinäkyvä tausta, sääkello seuraaville 12 tunnille ja sen alla neljä seuraavaa päivää">

*Sääkello Samsung-puhelimessa (versio 0.4.1, läpinäkyvä tausta, korkea widget). Joensuu la 28.11.2026 klo 19.32.*

| Läpikuultava tausta | Läpinäkyvä tausta | Tunnit |
|---|---|---|
| <img src="screenshots/saakello-lapikuultava.png" width="280" alt="Sääkello-widget läpikuultavalla taustalla: Helsinki 0,8°, seuraavat 12 tuntia kellotauluna, yö tummana, aurinko klo 12:n kohdalla ja tuulinuoli itään, kuplassa 4 m/s"> | <img src="screenshots/saakello-lapinakyva.png" width="280" alt="Sama sääkello ilman taustaa: valkoinen teksti varjolla taustakuvan päällä"> | <img src="screenshots/tunnit.png" width="280" alt="Tunnit-widget: seuraavat tunnit symboleineen, lämpötiloineen, tuulineen ja kuvauksineen"> |

*Kuvakaappaukset: sääkello 0.6.0, tunnit 0.2.0 (Android-emulaattori, 28.11.2026).*

<img src="screenshots/saakello-paivat.png" width="300" alt="Korkea sääkello-widget läpinäkyvällä taustalla: kellon alla seuraavat neljä päivää symboleineen ja lämpötiloineen">

*Korkea widget (0.6.0): kellon alle mahtuvat seuraavat päivät, kunkin päivän ylin lämpötila.*

### Sääkellon lukeminen

- Kello kattaa seuraavat 12 tuntia. **Nuolenkärki** reunalla on nyt, ja siitä edetään
  myötäpäivään. Kapea **sauma** juuri ennen nuolta kertoo, mihin asti kello ulottuu (esim. *su 6.30*).
- **Ulkokehän luvut** ovat kunkin tunnin lämpötilat kuin kellon numerot: sininen pakkasta,
  oranssi plussaa. **Sisäkehällä** on saman tunnin sääsymboli.
- **Palkit** keskellä: ulospäin = lämpimämpi kuin nyt, sisäänpäin = kylmempi. Keskellä on
  nykyinen lämpötila. Palkin väri liukuu keskirenkaalta päähän: nykyisen lämpötilan väri →
  muutoksen suunta (oranssi lämpenee, sininen kylmenee) → ennustetun tunnin lämpötilan väri.

  | Lämpenee pakkasella (−13 → −2) | Kylmenee plussalta (+3 → −4) |
  |---|---|
  | <img src="screenshots/palkit-lampenee.png" width="230" alt="Palkit sinisestä oranssin kautta vaaleansiniseen"> | <img src="screenshots/palkit-kylmenee.png" width="230" alt="Palkit sisäänpäin oranssista sinisen kautta"> |

  *Esimerkkikellot simuloidulla datalla.*
- **Tuulinuoli** keskikiekon ympärillä (0.6.0): kärki osoittaa, minne tuuli puhaltaa seuraavien
  12 tunnin aikana, ja vastakkaisen puolen kuplassa on keskituuli (m/s). Väri: tavallinen alle
  8 m/s, turkoosi 8–13, violetti 14 tai yli. Kääntyvä tuuli piirretään haaleana. Alle 2 m/s
  kiekon ympärillä on kaksoisrengas (tyyntä).

  <img src="screenshots/tuuli-myrsky.png" width="230" alt="Sääkello syysmyrskyssä: violetti tuulinuoli osoittaa koilliseen, kuplassa 16 m/s">

  *Simuloitu syysmyrsky: lounaistuuli 16 m/s.*
- **Tumma tausta on yö** juuri tällä paikalla, hämärä liukuu vaaleasta tummaan.
- **Klo 12:n kohdalla** on aurinko (keskipäivä) tai kuu oikeassa vaiheessaan (keskiyö,
  vieressä uuden päivän nimi). Kaamoksessa aurinko on horisontin alla, yöttömänä yönä
  horisontin yllä.

<img src="screenshots/3-paivaa.png" width="250" alt="3 päivää -widget"> <img src="screenshots/10-paivaa-tumma.png" width="250" alt="10 päivää -widget tummassa tilassa">

*3 päivää ja 10 päivää (kuvat versiosta 0.1.0).*

## Lataus

**Uusin versio:** <https://github.com/19115953/saakortit-android/releases/latest/download/saakortit.apk>

Linkki osoittaa aina uusimpaan versioon. Kaikki versiot ja muutokset:
[Releases](https://github.com/19115953/saakortit-android/releases) ja [CHANGELOG.md](CHANGELOG.md).

Vaatii Android 8.0:n tai uudemman.

## Asennus

1. Avaa yllä oleva latauslinkki puhelimella.
2. Avaa ladattu `saakortit.apk` (ilmoituksesta tai Lataukset-kansiosta).
3. Puhelin kysyy lupaa asentaa sovelluksia tästä lähteestä (selain tai
   tiedostonhallinta). Salli se ja palaa takaisin. Tämä on normaalia, kun
   sovellus ei tule Play-kaupasta.
4. Google Play Protect varoittaa todennäköisesti, ettei se tunne sovellusta.
   Paina **Lisätietoja** → **Asenna ilman skannaamista**. (Myös *Skannaa sovellus*
   käy, mutta se voi kestää hetken.)
5. Lisää widget: paina aloitusnäyttöä pitkään → *Widgetit* → **Sääkortit**, ja vedä
   *Sääkortti* aloitusnäytölle. (Widgettihaku ei välttämättä löydä sanaa "sää";
   kirjoita hakuun pelkkä **S** tai selaa listaa.)
6. Esiin tulee asetusikkuna: kirjoita paikka (esim. *Kilpisjärvi* tai *Levi,Kittilä*)
   tai paina **Käytä nykyistä sijaintia**, valitse näkymä ja paina **Lisää widget**.

### Käyttö

- **Näkymät:** *Sääkello* (oletus), *Nyt* (vain nykyinen sää), *Tunnit*, *3 päivää*
  (huomisesta alkaen illalla), *10 päivää*.
- **Tausta:** *Läpikuultava* (oletus), *Peittävä* tai *Läpinäkyvä* (valkoinen teksti varjolla;
  sopii tummille taustakuville). Valitaan widgetin asetuksissa.
- **Koko:** widgetin kokoa voi muuttaa painamalla sitä pitkään ja vetämällä
  reunoista. Rivejä näkyy niin monta kuin mahtuu.
- **Asetusten muutos:** paina widgettiä pitkään ja napauta kynäkuvaketta (Android 12+).
  Vanhemmissa Androideissa poista widget ja lisää uusi.
- **Napautus** avaa saman paikan sään selaimessa (saa.vartit.fi).
- Lämpötila on lähimmän sääaseman viimeisin havainto (asema ja aika näkyvät
  widgetissä). Jos asemaa ei ole lähellä, näytetään ennuste.
- Tiedot päivittyvät noin puolen tunnin välein. Sovelluksen **Päivitä nyt** -painike
  hakee heti.

### Jos widget ei päivity

Jotkin puhelimet (erityisesti Samsung) voivat nukuttaa sovelluksia virransäästön
vuoksi. Avaa puhelimen *Asetukset* → *Sovellukset* → **Sääkortit** → *Akku* →
**Ei rajoituksia**.

## Päivitys

> **Versiosta 0.5.0 alkaen sovelluksella on uusi tunnus.** Jos puhelimessa on versio 0.1.0–0.4.2,
> poista se ensin (paina kuvaketta pitkään → *Poista asennus*), asenna uusi ja lisää widgetit
> uudelleen. Sen jälkeen päivitykset asentuvat taas vanhan päälle.

Lataa uusi APK samasta linkistä ja asenna se vanhan päälle. Widgetit ja niiden
asetukset säilyvät. (Sovellus ei päivity itsestään.)

## Tietosuoja

- Sovellus hakee säätiedot vain Ilmatieteen laitoksen avoimesta rajapinnasta
  (`opendata.fmi.fi`). Kysely sisältää widgetin paikan koordinaatit, ei muuta.
- **Sijainti** kysytään vain, jos painat *Käytä nykyistä sijaintia*. Silloin haetaan
  yksi karkea sijainti (pyöristettynä noin 1 km:iin), josta haetaan lähimmän paikan
  nimi. Sovellus ei seuraa sijaintia taustalla.
- Ei mainoksia, ei analytiikkaa, ei kirjautumista.
- Käyttöoikeudet: internet, verkon tila ja karkea sijainti (vain asetusikkunassa).

## Lähteet ja lisenssit

- Sää- ja havaintotiedot: [Ilmatieteen laitos, avoin data](https://www.ilmatieteenlaitos.fi/avoin-data),
  CC BY 4.0. Widgetissä näkyvä FMI O DATA -merkki on Ilmatieteen laitoksen
  avoimen datan merkki.
- Sääsymbolit: Ilmatieteen laitos ([fmidev/opendata-resources](https://github.com/fmidev/opendata-resources)), MIT.

## Tarkistus (vapaaehtoinen)

Jokaisen julkaisun mukana on `SHA256SUMS`. Kaikki versiot on allekirjoitettu
samalla avaimella:

```
Allekirjoittaja:    CN=Saakortit
Varmenteen SHA-256: 3b98becbcdbafc7f3a0075fc3a3c5dedaff71cc5daa742e66590344e1c0e5ef9
```

## Palaute

Avaa [issue](https://github.com/19115953/saakortit-android/issues) (vaatii GitHub-tilin)
tai kerro suoraan sovelluksen jakajalle. Kerro puhelimen malli, Android-versio ja
mieluiten kuvakaappaus.

---

## In English

A home-screen weather widget for Finland (iPhone version: [saakortit-iphone](https://github.com/19115953/saakortit-iphone)). Each widget shows one place with one
view (weather clock / now / hourly / 3 days / 10 days; the clock shows the next 12 hours
as a clock face with temperatures as the hour values, place-exact day/night and the 12-hour wind as an arrow with the mean speed in a bubble), and you can add several widgets for the same
place. Data: the nearest weather station's observation plus FMI's edited forecast, from
the **Finnish Meteorological Institute's open data** (CC BY 4.0). **This is not an
FMI app.** This repo only distributes the APK; the source is private.

- **Download (always the latest):** <https://github.com/19115953/saakortit-android/releases/latest/download/saakortit.apk>
- **Requires** Android 8.0+.
- **Upgrading from 0.1.0–0.4.2:** 0.5.0 has a new app id; uninstall the old app first, then
  install and add the widgets again.
- **Install:** open the APK and allow installs from your browser or file manager.
  Google Play Protect will likely warn that it doesn't know the app: tap *More
  details* → *Install without scanning*. Then long-press the home screen →
  *Widgets* → **Sääkortit**, drag it out, and pick the place and view.
- **Change settings:** long-press the widget → pencil (Android 12+).
- **Privacy:** it only talks to `opendata.fmi.fi`. Location is used only when you tap
  "use current location" during setup: one coarse fix, rounded to ~1 km. No ads,
  no analytics.
