# Forever-rute

Addon for World of Warcraft: Forever. Det viser hvilke quester du bør ta, i hvilken rekkefølge, og hvor du skal gå.

Addonet har ingen ferdig rute. Det leser questloggen din og de ledige questene i sonen, og regner ut korteste vei mellom dem. Det virker derfor for både Horde og Alliance.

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

Tegnene i panelet: `!` hent quest, `?` lever quest, `*` løs et mål.

## Ny utgivelse

```powershell
.\release.ps1 0.2.0
```

Skriptet setter versjonen, lager en commit og en tagg, og sender dem til GitHub. GitHub bygger zip-filen og utgivelsen.
