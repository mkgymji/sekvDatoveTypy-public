# retezce.py
# Sekvenční datové typy -- Řetězce (str)
# Seminář IVT, 3. ročník gymnázia
# author: Michal Kočer

#### LITERÁLY -- způsoby zápisu
s1 = "Ahoj světe"           # dvojité uvozovky
s2 = 'Ahoj světe'           # jednoduché uvozovky (stejné)
s3 = """Tento řetězec
má více řádků
a je to jeden literál."""    # trojité -- víceřádkový
s4 = r"C:\nový\soubor"      # raw string -- \n se nebere jako konec řádku

print(s1)
print(s3)
print(s4)
print()

#### SPECIÁLNÍ ZNAKY
print("konec\nřádku")        # \n -- nový řádek
print("tabulátor:\tdalší")   # \t -- tabulátor
print("zpětné lomítko: \\")  # \\ -- literální zpětné lomítko
print("\x41\x42\x43")        # \x41 = 'A', \x42 = 'B', \x43 = 'C' (hex ASCII)
print("\U0001F642")           # Unicode znak přes kódový bod
print("\N{BLACK CHESS KNIGHT}")  # Unicode znak přes název
print()

#### ZÁKLADNÍ OPERACE
slovo    = "Ahoj"
sequence = "Jak se daří!"

print(10 * slovo)              # opakování: "AhojAhojAhoj..."
print(slovo + "! " + sequence) # zřetězení: "Ahoj! Jak se daří!"
print(len(slovo))              # délka: 4
print(len(sequence))           # délka: 12
print("se" in sequence)        # True  -- test přítomnosti
print("xyz" not in slovo)      # True  -- negace
print(str(42) + " je číslo")   # str() -- konverze čísla na řetězec
print()

#### PRINT() -- PARAMETRY sep= a end=
print("Jan", "Petr", "Eva")                        # výchozí sep=" "
print("Jan", "Petr", "Eva", sep=", ")              # sep=", "
print("Jan", "Petr", "Eva", sep="\n")              # každé jméno na řádek
print("Řádek 1 ", end="")                          # bez konce řádku
print("pokračuje na stejném řádku")
print()

#### F-STRINGY -- základní použití
jmeno = "Jana"
vek   = 17
print(f"Jmenuji se {jmeno} a je mi {vek} let.")
print(f"Za rok mi bude {vek + 1} let.")            # výraz v {}
print(f"Délka jména: {len(jmeno)} písmen")
print(f"Jméno velkými: {jmeno.upper()}")           # volání metody v {}
print()

#### INDEXOVÁNÍ A ZÁPORNÉ INDEXY
#   index:    0    1    2    3    4    5    6    7
#           +----+----+----+----+----+----+----+----+
#   slovo   | č  | o  | k  | o  | l  | á  | d  | a  |
#           +----+----+----+----+----+----+----+----+
#   záp.:    -8   -7   -6   -5   -4   -3   -2   -1
slovo = "čokoláda"
print(slovo[0])       # 'č' -- první znak
print(slovo[4])       # 'l'
print(slovo[-1])      # 'a' -- poslední znak
print(slovo[-2])      # 'd' -- předposlední
print()

#### SLICING
print(slovo[0:4])     # 'čoko'  -- index 0,1,2,3 (4 se nezapočítá)
print(slovo[:4])      # 'čoko'  -- od začátku
print(slovo[4:])      # 'láda'  -- do konce
print(slovo[-3:])     # 'áda'  -- poslední 3 znaky
print(slovo[:])       # 'čokoláda'  -- kopie celého řetězce
print(slovo[::2])     # 'čkld'  -- každý druhý znak
print(slovo[::-1])    # 'adálokoč' -- obrácený řetězec
print("Příliš žluťoučký kůň"[::-1])
print()

#### NEMĚNITELNOST (IMMUTABLE)
slovo = "Ahoj"
# slovo[0] = "a"  # CHYBA: TypeError: 'str' object does not support item assignment

# Nový řetězec "nahradí" proměnnou:
slovo2 = slovo          # slovo2 ukazuje na stejný objekt
slovo  = "Čau"          # slovo teď ukazuje na NOVÝ objekt
print("slovo: ", slovo)   # 'Čau'
print("slovo2:", slovo2)  # 'Ahoj' -- zůstalo, aliasing nevadí (str je immutable)
print()

#### ITERACE
text = "Ahoj"
# for cyklus -- přímý přístup ke znakům
for znak in text:
    print(znak, end=" ")
print()

# while cyklus -- s indexem
i = 0
while i < len(text):
    print(text[i], end=" ")
    i += 1
print()

# enumerate -- index + hodnota zároveň
for i, znak in enumerate(text):
    print(f"  [{i}] = '{znak}'")
print()

#### METODY -- ZMĚNA VELIKOSTI PÍSMEN
s = "ahoj světe"
print(s.upper())       # 'AHOJ SVĚTE'
print(s.lower())       # 'ahoj světe'
print(s.capitalize())  # 'Ahoj světe' -- první slovo
print(s.title())       # 'Ahoj Světe' -- každé slovo
print()

#### METODY -- OŘEZÁNÍ MEZER
s = "     hodně mezer     "
print(f"'{s.strip()}'")    # ořez z obou stran
print(f"'{s.lstrip()}'")   # ořez zleva
print(f"'{s.rstrip()}'")   # ořez zprava
print()

#### METODY -- HLEDÁNÍ
s = "abrakadabra"
print(s.count("a"))         # 5 -- počet výskytů
print(s.index("k"))         # 4 -- index prvního výskytu (chyba, pokud není)
print(s.find("k"))          # 4 -- index prvního výskytu (-1, pokud není)
print(s.find("xyz"))        # -1 -- nenalezeno
print("k" in s)             # True
print()

#### METODY -- TRANSFORMACE
s = "ahoj světe"
print(s.replace("ahoj", "čau"))    # 'čau světe'
print(s.replace("e", "E"))         # nahradí všechny výskyty
print()

#### METODY -- SPLIT A JOIN (PROPOJENÍ S LISTY)
věta = "Jan Petr Eva Lucie"
slova = věta.split()               # rozdělí podle mezer: ['Jan', 'Petr', 'Eva', 'Lucie']
print(slova)
print(len(slova))                  # 4 -- počet slov

datum = "2025-12-31"
části = datum.split("-")           # ['2025', '12', '31']
print(části)

# join -- obrácená operace k split
print(" | ".join(slova))           # 'Jan | Petr | Eva | Lucie'
print(", ".join(["A", "B", "C"])) # 'A, B, C'
print()

#### METODY -- TESTOVÁNÍ
print("abc".isalpha())     # True  -- jen písmena
print("123".isdigit())     # True  -- jen číslice
print("abc123".isalnum())  # True  -- písmena nebo číslice
print("   ".isspace())     # True  -- jen mezery
print("Ahoj".startswith("Ah"))  # True
print("Ahoj".endswith("oj"))    # True
print()

#### ASCII A UNICODE
print(ord("A"))            # 65  -- ASCII kód znaku 'A'
print(ord("a"))            # 97
print(ord("Č"))            # 268 -- Unicode kódový bod
print(chr(65))             # 'A' -- znak s kódem 65
print(chr(268))            # 'Č'
print(chr(0x1F600))        # 😀  -- emoji z hex kódu

# Praktická ukázka: Caesarova šifra (ukázka principu)
znak  = "H"
posun = 3
zasifrovany = chr((ord(znak) - ord("A") + posun) % 26 + ord("A"))
print(f"'{znak}' + {posun} = '{zasifrovany}'")   # 'H' + 3 = 'K'
