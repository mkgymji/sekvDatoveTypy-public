# Sekvenční datové typy v Pythonu

Výukový materiál pro seminář IVT, 3. ročník gymnázia.

## Lekce

| Lekce | Dokument | Zadání |
|---|---|---|
| Řetězce (`str`) | `retezce/dokument/` | Caesarova šifra |
| Listy (`list`) | `listy/dokument/` | Správce výsledků z testu |

## Demonstrační skripty

```bash
python python/retezce.py   # ukázky práce s řetězci
python python/listy.py     # ukázky práce s listy
```

## Sestavení PDF

**Linux / macOS:**
```bash
make              # zkompiluje vše
make retezce      # jen lekce o řetězcích
make listy        # jen lekce o listech
make clean        # smaže pomocné soubory
```

**Windows:**
```powershell
.\Build.ps1                    # zkompiluje vše
.\Build.ps1 retezce            # jen lekce o řetězcích
.\Build.ps1 listy              # jen lekce o listech
.\Build.ps1 retezce-dokument   # jen výukový text řetězce
.\Build.ps1 -Clean
```

## Požadavky

- LaTeX: MiKTeX nebo TeX Live (XeLaTeX + latexmk)
- Python 3.8+ (pro demonstrace, bez závislostí)
