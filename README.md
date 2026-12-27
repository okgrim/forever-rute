# Forever-rute

Addon for World of Warcraft: Forever. Det viser hvilke quester du bør ta, i hvilken rekkefølge, og hvor du skal gå.

Addonet har ingen ferdig rute. Det leser questloggen din og de ledige questene i sonen, velger bort quester som gir lite XP for tiden de tar, og regner ut korteste vei mellom resten. Det virker for både Horde og Alliance.

## Installer

**Med WowUp (gir oppdateringer):**
1. Åpne WowUp og velg WoW Forever.
2. Velg «Install from URL».
3. Lim inn adressen til dette repoet.

**For hånd:**
1. Last ned siste zip-fil fra [Releases](../../releases/latest).
2. Pakk ut mappen `ForeverRute` i `World of Warcraft\_forever_\Interface\AddOns`.
3. Start spillet på nytt.

## Bruk

| Kommando | Virkning |
|---|---|
| `/fr` | Vis eller skjul panelet |
| `/fr lås` | Lås eller frigjør panelet |
| `/fr skala 1.2` | Endre størrelsen (0.5–2) |
| `/fr antall 8` | Antall steg i listen (0–10) |
| `/fr lav` | Ta med grå quester |
| `/fr gruppe` | Ta med gruppe- og elitequester |
| `/fr nivå 2` | Hvor mange nivå over deg en quest kan være |
| `/fr pin` | Kartnål på neste steg av eller på |
| `/fr reset` | Flytt panelet til midten |

## Slik leser du panelet

Teksten har tre farger: hvit er det du skal gjøre, gull er overskrifter og hvem du skal til, rød er advarsler. All annen farge sitter i merkene foran questen.

| Merke | Betydning |
|---|---|
| Gult `!` | Hent questen |
| Grønt `?` | Lever questen |
| Lyst `>` | Løs et mål i questen |
| `S` `A` `B` `C` `I` | Klassen fra questbiblioteket, se under |

Hold musen over et steg for å se hvem, nivå, XP og hvor forslaget kommer fra.

Hver rad har et kryss. Klikk krysset for å fjerne questen fra listen. Knappen nederst i panelet henter tilbake den siste du fjernet.

## Questbiblioteket

Addonet har et bibliotek med 4 953 quester. Hver quest har en klasse som viser hvor mye den er verdt:

| Klasse | Betydning |
|---|---|
| **S** | Ta alltid. Blant de 20 % beste på nivået sitt. |
| **A** | Ta. |
| **B** | Ta hvis den ligger i veien. |
| **C** | Kan droppes. Ruten tar den ikke med (`/fr alt` tar den med). |
| **I** | Instansquest. Ruten tar den ikke med (`/fr gruppe` tar den med). |

Verdien er anslått XP per minutt. Regnestykket bruker XP-belønning, reisevei mellom giver, mål og mottaker, antall mål, drop-rater, om målene deles med en annen quest, og XP fra oppfølgerquester. Tidene er anslag. 99 quester har tid målt av spillere, og 986 quester mangler måldata og er regnet med standardtid.

Hele listen ligger i [bibliotek/quester.csv](bibliotek/quester.csv). Vektene står øverst i `tools/bygg_bibliotek.py`.

| Kommando | Virkning |
|---|---|
| `/fr alt` | Ta med quester i klasse C |
| `/fr bibliotek` | Forslag fra biblioteket: automatisk, alltid eller aldri |
| `/fr hopp` | Kryss ut neste steg, for eksempel en quest som ikke finnes |
| `/fr kryss` | List questene du har krysset ut |
| `/fr kryss angre` | Hent tilbake den siste du krysset ut |
| `/fr kryss 123` | Hent tilbake questen med denne id-en |
| `/fr kryss nullstill` | Hent tilbake alle |
| `/fr meg` | List quester for klassen, yrkene og rasen din |
| `/fr talent` | Vis talentbygget, hva som gjenstår og hvilke bygg som finnes |
| `/fr talent <navn>` | Velg et annet bygg, for eksempel `/fr talent holy` |
| `/fr talent vis <navn>` | Vis et bygg uten å velge det |

Listen over fjernede quester gjelder figuren du spiller.

Noen forslag kommer fra biblioteket og er ikke bekreftet av spillet. Det står i forklaringen når du holder musen over steget. Panelet viser navnet på den du henter questen hos. Hvis du snakker med ham og han ikke tilbyr questen, hopper addonet over den selv.

Biblioteket kjenner klasse-, yrkes- og rasequester. Panelet viser de tre nærmeste under «For deg», og varsler når et yrke står på maks.

## Reisemål

`/fr dit <sted>` søker opp en sone, en flight master eller en navngitt figur og setter stedet som reisemål. `/fr dit 45 60` bruker koordinater i sonen du står i. Du kan også sette spillets egen kartnål på kartet; addonet tar den som reisemål. `/fr dit av` eller krysset i panelet fjerner målet.

Reisemålet går foran questene. Bakkepilen, merket i verdenen og sving-varselet viser vei dit.

Tjenester: `/fr dit trener` (nærmeste klassetrener for nivået ditt), `/fr dit mining` eller et annet yrke (yrkestrener), `/fr dit postkasse`, `/fr dit fly`, og instanser på navn (`/fr dit deadmines`).

Slik finner addonet veien:

- **Passasjer mellom soner.** Addonet kjenner sonegrensene og stedene der spillere faktisk har gått fra én sone til den neste. Ruten går via disse passasjene, så pilen ikke peker gjennom fjellet mellom to soner. Inne i en sone peker den i rett linje.
- **Flyruter med tider.** Addonet regner ut om det er raskere å fly, viser nærmeste flight master du har, hvilken du skal fly til, mellomstopp og flytid. Flyrutene dine lærer det første gang du åpner flykartet hos en flight master.
- **Båter og zeppelinere.** Er målet på det andre kontinentet, viser addonet nærmeste kai og hvor lenge turen tar.
- **Ekte gangveier.** Har du addonet [Shortest Path Forever](https://github.com/cjber/shortest-path-forever) installert, spør Forever-rute det om ruten og følger svingene i den.

Reisedataene kommer fra ForeverDB (Shortest Path Forever, klientens sonegrenser og opptak fra spillere) og bygges med `tools/bygg_reise.py`. `tools/test_reise.py` kjører rutingen i en Lua-tolk.

## Kamphjelper

Under figuren står hva du bør trykke nå, med ikon, og tidtakere for det som løper ut (røde når det haster). Den vises i kamp og når du har et fiendtlig mål.

| Klasse | Regler i prioritert rekkefølge |
|---|---|
| Paladin | hold en Seal oppe, Hammer of Wrath, Judgement, Exorcism |
| Priest | Shadow Word: Pain, Vampiric Embrace, Mind Blast, Devouring Plague, fyll med Mind Flay eller Smite |
| Warlock | Corruption, Curse of Agony, Immolate, fyll med Shadow Bolt |
| Hunter | Hunter's Mark, Serpent Sting, Aimed Shot, Multi-Shot, Arcane Shot |
| Warrior | Battle Shout, Execute, Overpower, Rend, Mortal Strike, Bloodthirst |
| Shaman | Lightning Shield, Flame Shock, Stormstrike, Earth Shock, fyll med Lightning Bolt |
| Rogue | Slice and Dice, Riposte, fyll med Sinister Strike |
| Druid | Moonfire, Insect Swarm, fyll med Wrath |
| Mage | Fire Blast, fyll med Frostbolt eller Fireball |

Regler for trolldommer du ikke kan, hoppes over. `/fr kamp` slår den av eller på, `/fr kamp 1.3` endrer størrelsen, og `/fr kamp flytt 0 -250` flytter den. Reglene ligger i `ForeverRute/Combat.lua`.

Nyere klienter kan skjule kampdata for addons. Da skriver addonet én melding i chatten, og kamphjelperen står tom.

## Spøk for priester

Spiller du priest, dukker det med 8 til 25 minutters mellomrom opp en frekk melding på bosnisk midt på skjermen, med raid warning-lyden. Ikke i kamp. `/fr spøk` slår den av, og `/fr spøk nå` viser en med en gang.

## Svarboken

`/fr bok` åpner et vindu med kapitler:

- **Yrker:** nivået ditt i hvert yrke, når du må til treneren, hva du kan sanke nå og hvor, og hvilke oppskrifter som gir poeng (åpne yrkesvinduet først). Krav og soner er Classic-tall og ikke bekreftet for Forever.
- **Talenter:** bygget ditt med status, og de andre byggene for klassen.
- **Buffer:** hva som mangler, og reglene for klassen.
- **Quester:** quester for klassen, yrkene og rasen din.
- **Hjelp:** alle kommandoer og hva merkene betyr.

`/fr bok yrker` åpner rett på et kapittel.

## Merke i spillverdenen

Spillet har sin egen navigasjon som står på målet i selve verdenen. Addonet setter kartnålen på neste steg og henger sitt eget merke på det punktet: hva du skal gjøre, navnet på questen, og en pil ned mot stedet. Hul hvit pil betyr antatt quest.

Når målet er utenfor skjermen, viser addonet «Sving venstre», «Sving høyre» eller «Snu» med en stor pil. Bakkepilen bruker det samme punktet, så den følger kameraet.

`/fr 3d` slår merket av eller på. Kommandoen slår også på spillets innstilling «In-Game Navigation» når den er av. Uten spillets navigasjon faller addonet tilbake på bakkepilen etter retningen figuren ser.

## Bakkepil

Pilen ligger på bakken foran figuren og peker mot neste steg. Avstanden står under.

- Fylt gull pil: steget er bekreftet (en quest i loggen, eller en quest spillet viser som ledig).
- Hul hvit pil og teksten «antatt»: forslag fra biblioteket som spillet ikke har bekreftet. Questen kan mangle.

Addons kan ikke tegne i selve spillverdenen. Pilen er tegnet med perspektiv på skjermen og passer når kameraet står bak figuren. `/fr bakke` slår den av eller på, `/fr bakke 1.3` endrer størrelsen, og `/fr bakke y -90` flytter den opp eller ned.

I listen har antatte quester et grått merke med «~», og bekreftede et gull merke med «!».

## Talentbygg

Addonet har bygg for Paladin (Retribution 12/8/31) og Priest (Shadow 13/0/38 for levling alene, Holy 14/37/0 for healing i instanser, Discipline 38/13/0 for skjold og healing i liten gruppe). Det første bygget er standard, og `/fr talent <navn>` bytter. Panelet viser neste talent, og varsler i rødt når du har et ledig talentpoeng. `/fr talent` viser hele rekkefølgen. Andre klasser har ikke bygg ennå; legg dem til i `ForeverRute/Talents.lua`.

## Buff-varsler

Panelet varsler i rødt når du eller gruppen mangler en buff du selv kan gi. Addonet sjekker bare buffer figuren din har lært.

| Klasse | Varsler om |
|---|---|
| Paladin | Righteous Fury, en Blessing (hvilken som helst) på deg og gruppen, en Aura |
| Priest | Power Word: Fortitude på deg og gruppen, Inner Fire |
| Mage | Arcane Intellect på deg og gruppen, en Armor |
| Druid | Mark of the Wild på deg og gruppen |
| Warlock | Demon Skin eller Demon Armor |
| Shaman | Lightning Shield |
| Hunter | en Aspect |

Varslene oppdateres ikke i kamp. `/fr buff` viser reglene og buffene addonet ser på deg. `/fr buff av` slår av alt, og `/fr buff fury` slår av én regel (nøkkelen står i listen).

## Kilder og lisens

Biblioteket er bygd fra [ForeverDB](https://github.com/foreverfraddons/forever-db) (utgave 50726065), som fletter QuestieDB, AllTheThings, VMaNGOS, cMaNGOS, pfQuest og opptak fra spillere. Dataene er lisensiert under GPL-3.0. Addonet er derfor også lisensiert under GPL-3.0, se [LICENSE](LICENSE).

## Bygg på nytt

```powershell
python -I tools/bygg_bibliotek.py
```

Skriptet leser ForeverDB-filene i `kilder/raw/foreverdb` og skriver `ForeverRute/Library.lua`. `tools/lag_pil.py` tegner 3D-pilen, og `tools/sjekk_lua.py` kontrollerer strukturen i Lua-filene.

## Ny utgivelse

```powershell
.\release.ps1 0.2.0
```

Skriptet setter versjonen, lager en commit og en tagg, og sender dem til GitHub. GitHub bygger zip-filen og utgivelsen.
