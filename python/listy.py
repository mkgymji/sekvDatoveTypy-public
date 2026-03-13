# listy.py
# Sekvenční datové typy -- Listy
# Seminář IVT, 3. ročník gymnázia
# author: Michal Kočer

#### VYTVOŘENÍ SEZNAMU
cisla  = [10, 11, 12, 13, 14, 15]
numb   = [0.1, 0.3, 2.8, 3.4, 15.8]
jmena  = ["Jan", "Jarek", "Ian", "John"]
hetero = ["Jiří", 5, 0.04, "Milan"]
prazdny = []
od_range = list(range(5))   # [0, 1, 2, 3, 4]

print("cisla:   ", cisla)
print("jmena:   ", jmena)
print("hetero:  ", hetero)
print("od_range:", od_range)
print()

#### INDEXOVÁNÍ A ZÁPORNÉ INDEXY
#   index:   0    1    2    3    4
#          +----+----+----+----+----+
#   cisla  | 10 | 20 | 30 | 40 | 50 |
#          +----+----+----+----+----+
#   záp.:   -5   -4   -3   -2   -1
cisla = [10, 20, 30, 40, 50]
print(cisla[0])          # 10 -- první prvek
print(cisla[-1])         # 50 -- poslední prvek
print(cisla[1:4])        # [20, 30, 40] -- slicing
print(cisla[:3])         # [10, 20, 30]
print(cisla[2:])         # [30, 40, 50]
print(cisla[::-1])       # [50, 40, 30, 20, 10] -- obrácený pořadí
print()

#### ITERACE -- while cyklus
i = 0
while i < len(cisla):
    prvek = cisla[i]
    print(prvek, end=" ")
    i += 1
print()

#### ITERACE -- for cyklus (elegantnější)
for prvek in cisla:
    print(prvek, end=" ")
print()
print()

#### OPERÁTORY
a = [0, 1, 2]
b = [3, 4, 5]
c = a + b         # zřetězení: [0, 1, 2, 3, 4, 5]
d = a * 3         # opakování: [0, 1, 2, 0, 1, 2, 0, 1, 2]
print("c = a + b  =", c)
print("d = a * 3  =", d)
print("len(c)     =", len(c))
print("15 in c    =", 15 in c)   # False
print("2  in a    =", 2 in a)    # True
print()

#### MUTABILITA -- seznam je měnitelný, řetězec není
cisla   = [10, 11, 21, 31, 41, 51]
pozdrav = "Ahoj"
cisla[2]  = 55          # OK -- seznam (list) je MUTABLE
# pozdrav[2] = "i"      # CHYBA! -- string je IMMUTABLE

# Pozor na sdílení referencí (aliasing)!
a = [1, 2, 3]
b = a               # b je ALIAS na stejný objekt, ne kopie
b[0] = 99
print("a:", a)      # [99, 2, 3] -- změnilo se i a!
print("b:", b)      # [99, 2, 3]
# Opravdová kopie: b = a.copy()  nebo  b = a[:]
print()

#### PŘIDÁVÁNÍ PRVKŮ
cities = []
cities.append("Praha")          # přidá jeden prvek na konec
cities.append("Brno")
cities.extend(["Ostrava", "Plzeň"])   # přidá více prvků
print("cities:", cities)
###
seznam = []
seznam.extend("Ahoj")           # extend bere iterovatelný objekt
print("extend string:", seznam) # ['A', 'h', 'o', 'j']
rada = []
rada.extend(range(5))
print("extend range: ", rada)   # [0, 1, 2, 3, 4]
print()

#### MAZÁNÍ PRVKŮ
balicek = ["♦10", "♣J", "♥A", "♠2", "♠Q"]
print("původní balíček:", balicek)

del balicek[0]              # smaže prvek na indexu 0
print("po del [0]:     ", balicek)

karta = balicek.pop()       # odebere a VRÁTÍ poslední prvek
print("pop() vrátil:   ", karta)
print("po pop():       ", balicek)

if "♥A" in balicek:
    balicek.remove("♥A")    # odstraní první výskyt hodnoty
print("po remove(♥A):  ", balicek)

balicek.clear()             # vyprázdní celý seznam
print("po clear():     ", balicek)  # []
print()

#### ŘAZENÍ
seznam = [4, 7, 8, 3, 5, 2, 4, 8, 5]
print("před sort:           ", seznam)
seznam.sort()               # seřadí vzestupně IN-PLACE (změní původní seznam)
print("sort() vzestupně:    ", seznam)
seznam.sort(reverse=True)   # seřadí sestupně
print("sort(reverse=True):  ", seznam)
print()

#### PRAKTICKÝ PŘÍKLAD: balíček karet (vnořené for cykly)
balicek = []
for barva in ['♠', '♥', '♦', '♣']:
    for hodnota in list(range(2, 11)) + ['J', 'Q', 'K', 'A']:
        balicek.append(str(hodnota) + barva)
print("Karet v balíčku:", len(balicek))   # 52
print("Prvních 5:", balicek[:5])
print()

#### LIST COMPREHENSION
ovoce  = ["apple", "banana", "cherry", "kiwi", "mango"]

# tradiční způsob (explicitní cyklus):
ovoceA = []
for x in ovoce:
    if "a" in x:
        ovoceA.append(x)

# list comprehension (zkrácený zápis):
ovoceB = [x for x in ovoce if "a" in x]

print("tradiční:      ", ovoceA)
print("comprehension: ", ovoceB)   # stejný výsledek
# Obecná forma: [výraz for prvek in seznam if podmínka]
print()

#### VÍCEROZMĚRNÉ SEZNAMY (seznam seznamů)
studenti = [
    ["Jirka", "7.A", 1.28],
    ["Fanda", "3.A", 2.33],
    ["Jana",  "3.B", 1.10],
]
print(studenti[1])         # ["Fanda", "3.A", 2.33]
print(studenti[2][0])      # "Jana"

# Procházení vícerozměrného seznamu:
for student in studenti:
    jmeno, trida, prumer = student
    print(f"  {jmeno:8} {trida}  průměr {prumer:.2f}")
print()

#### POKROČILÉ ŘAZENÍ (lambda -- volitelné)
studenti.sort(key=lambda x: x[2])           # seřadí podle průměru (vzestupně)
print("Seřazeno podle průměru (nejlepší první):")
studenti.sort(key=lambda x: x[2], reverse=False)
for s in studenti:
    print(f"  {s[0]:8} {s[1]:5} {s[2]:.2f}")
