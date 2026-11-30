library(tidyverse)

#DANE - RELOKOWANIE KOLUMN
pingu <- penguins

#przenieś na początek danych wszystkie kolumny typu factor
dplyr::relocate(pingu, is.factor(pingu), .before = all(pingu))
dplyr::relocate(pingu, dplyr::where(\(x) is.factor(x)))


#PRACA NA KOLUMNACH, MODYFIKACJA ZAWARTOŚCI ITD.
#dplyr::mutate()
nieloty <- penguins

#podziel kolumna "klasycznie"
nieloty$bill_len / nieloty$bill_dep
nieloty[, 3] / nieloty[, 4]
nieloty[, "bill_len"] / nieloty[, "bill_dep"]

#stwórz nową kolumne dzielenie w ramce danych nieloty na podstawie dzielenia bill_len przez bill_dep
nieloty <- penguins
nieloty$dzielenie <- nieloty$bill_len / nieloty$bill_dep

#PRACA Z MUTATE
#stwóz kolumne "dzielenie2" na podstawie dzielenia bill_len przez bill_dep
nieloty <- dplyr::mutate(nieloty, dzielenie2 = bill_len / bill_dep)

#dwie nowe kolumny ze wskazaniem pozycji
#kolumna "dodawanie" - flipper_len + body_mass, kolumna "logarytm" - logarytm z bill_dep wstawione po kolumnie species

nieloty <- dplyr::mutate(
  nieloty,
  dodawanie = flipper_len + body_mass,
  logarytm = log(bill_dep),
  .after = species
)

#body_mass jest w gramach - zamień to na kg i nadpisz w miejscu
dplyr::mutate(nieloty, body_mass_ = body_mass / 1000)

#W jednym poleceniu stworz kolumne masa_kg oraz masa_kg_zaokr (zaokrąglij do 1 miesjca po przecinku)
dplyr::mutate(
  nieloty,
  masa_kg = body_mass,
  masa_kg_zaokr = round(masa_kg),
  digits = 1
)

#stwórz kolumne o nazwie "zrodlo" ktorej wartosc to "Palmer Station"
nieloty <- dplyr::mutate(nieloty, zrodlo = "Palmer Station")

#TO ZWRÓCI BŁĄD
dplyr::mutate(nieloty, jakas_kolumna = c(1, 2))


#USUNIECIE KOLUMNY
# przez dplyr::select() z ramki nieloty usuń_dzielenie2
dplyr::select(nieloty, -dzielenie2)

#przez dplyr:mutate() z nadpisaniem trwale usuń
nieloty <- dplyr::mutate(nieloty, dzielenie2 = NULL)

#MUTOWANIE Z PORZUCENIEM bez przypisywania
#policz logarytm z bill_dep o nazwie "logarytm" i uzyj argumentu .keep = "none"
dplyr::mutate(nieloty, logarytm = log(bill_dep), .keep = "none")
#.keep = "none" pokazuje tylko wynik, zadna inna kolumne

#4 WARIANTY KEEP 
dplyr::mutate(penguins, iloraz = bill_len / bill_dep, .keep = "all")
dplyr::mutate(penguins, iloraz = bill_len / bill_dep, .keep = "unused")
dplyr::mutate(penguins, iloraz = bill_len / bill_dep, .keep = "used")
dplyr::mutate(penguins, iloraz = bill_len / bill_dep, .keep = "none")
