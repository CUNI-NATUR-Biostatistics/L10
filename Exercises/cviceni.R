#----------------------------------------------------------#
#
#      L10 — Tvar rozdělení, transformace a nelinearita
#        Praktické cvičení v R: kontrola lineárního modelu
#             Studenti biologie a ekologie
#                       O. Mottl
#                         2026
#
#----------------------------------------------------------#

#----------------------------------------------------------#
# Příprava -----
#----------------------------------------------------------#

#--------------------------------------------------#
## Jak získat a otevřít soubory -----
#--------------------------------------------------#
# Ke cvičení potřebujete tři soubory: tento skript cviceni.R a dva datové
# soubory, druhy_galapagy.csv a palmer_penguins.csv. Všechny najdete na
# webu kurzu:
# https://cuni-natur-biostatistics.github.io/L10/current/code/cviceni.R
# https://cuni-natur-biostatistics.github.io/L10/current/data/druhy_galapagy.csv
# https://cuni-natur-biostatistics.github.io/L10/current/data/palmer_penguins.csv
# Ostatní data jsou součástí každé instalace R.
#
# Jak soubory uložit:
# 1. Vytvořte složku L10_praktikum a v ní podsložku data.
# 2. Soubor cviceni.R uložte do složky L10_praktikum.
# 3. Oba soubory CSV uložte do podsložky data. Jejich jména neměňte.
# Pokud prohlížeč uloží soubory rovnou do složky Stažené soubory,
# přesuňte je odtud na uvedená místa.
#
# Jak otevřít projekt v RStudiu:
# RStudio Project je obyčejná složka, ve které pracujete. RStudio do ní
# přidá soubor .Rproj, pomocí kterého složku příště snadno znovu otevřete.
# Skript, data i výstupy zůstávají samostatnými soubory uvnitř složky.
# 1. V RStudiu zvolte File > New Project > Existing Directory.
# 2. Vyberte složku L10_praktikum a potvrďte Create Project.
# 3. V panelu Files otevřete cviceni.R.
# 4. Přes File > Save As si uložte vlastní kopii, například
#    cviceni_L10_prijmeni.R.
#
# Výsledná složka vypadá takto:
# L10_praktikum/
# ├── L10_praktikum.Rproj
# ├── cviceni.R
# └── data/
#     ├── druhy_galapagy.csv
#     └── palmer_penguins.csv

#--------------------------------------------------#
## Jak se skriptem pracovat -----
#--------------------------------------------------#
# Hlavní úlohy U01–U05 řešte v uvedeném pořadí, protože na sebe navazují.
# Úlohy navíc N01–N06 jsou dobrovolné. Slouží k dalšímu procvičování,
# klidně i po praktiku, a nemusíte je stihnout.
#
# Ve všech hlavních úlohách odhadnete lineární model, projdete jeho pět
# kontrol a rozhodnete, co zjištěný problém znamená a jak ho vyřešit.
# Začínáme ostrovy Galapág z přednášky a končíme u nich. Kontrolní
# seznam, který v úlohách vyplňujete, najdete v části Připomenutí před
# hlavními úlohami (oddíl Kontrolní seznam).
#
# Spouštění kódu:
# - Jeden příkaz spustíte tak, že do něj umístíte kurzor a stisknete
#   Ctrl + Enter.
# - Více příkazů najednou označte myší a stiskněte Ctrl + Enter.
# - Výsledky se vypisují v panelu Console, grafy v panelu Plots a vytvořené
#   objekty uvidíte v panelu Environment.
# - Starší grafy si v panelu Plots prohlédnete šipkami vlevo nahoře.
#
# Komentáře a odpovědi:
# - Řádky začínající znakem # jsou komentáře; R je nespouští.
# - Kód pište pod řádek "Vaše řešení". Slovní odpovědi pište jako komentáře.
# - Bloky označené „Ukázka“ jsou hotový kód, ne úkol. Označte všechny jejich
#   řádky a spusťte je Ctrl + Enter; nic odkomentovávat ani přepisovat
#   nemusíte.
#
# Když se něco pokazí:
# Pokud objekty v Environmentu neodpovídají skriptu, zvolte Session >
# Restart R. Restart smaže objekty z paměti, ale uložený skript zůstane.
# Potom spusťte skript znovu shora dolů, včetně ukázek a svých řešení.

#--------------------------------------------------#
## Výsledky učení a předpoklady -----
#--------------------------------------------------#
# Po cvičení byste měli umět:
# - po každém lineárním modelu projít pět kontrol a ke každé napsat
#   verdikt s důkazem,
# - popsat tvar rozdělení proměnné i residuí z histogramu a Q–Q grafu
#   a posoudit, zda je pro lineární model podstatný,
# - rozlišit úpravy, které mění jen polohu a měřítko (jednotky,
#   centrování), od úprav, které mění tvar (logaritmus, odmocnina),
# - rozpoznat zakřivený vztah a porovnat několik biologicky smysluplných
#   kandidátních modelů,
# - vysvětlit koeficienty po centrování a po logaritmické transformaci.
#
# Navazujeme na předchozí lekce: lm(), residuals(), fitted(), coef(),
# confint(), predict(), nobs(), AIC(), mean() s na.rm = TRUE, range(),
# boxplot(), hist(), qqnorm(), qqline() a cooks.distance() s orientační
# čarou 4/n. Z přednášky L10 znáte pět kontrol lineárního modelu,
# Shapiro–Wilkův test shapiro.test(), logaritmus log(), odmocninu sqrt()
# a kvadratický člen I(x^2). Nové funkce vysvětlujeme vždy u úlohy, kde
# je poprvé potřebujete.

#--------------------------------------------------#
## Technická kontrola a data -----
#--------------------------------------------------#
# Spusťte následující řádek. Vypíše verzi R. Očekávané výsledky ve skriptu
# platí pro R 3.6 a novější.
R.version.string

# Následující kód načte obě tabulky. Označte vše až po řádek
# data_tucnaci <- ... včetně a spusťte Ctrl + Enter.
# Cesty k souborům začínají ve složce otevřeného projektu. Pokud soubor
# chybí, R se zastaví a vypíše, co máte zkontrolovat.
soubor_ostrovy <- "data/druhy_galapagy.csv"
soubor_tucnaci <- "data/palmer_penguins.csv"
if (
  !all(file.exists(c(soubor_ostrovy, soubor_tucnaci)))) {
  stop(
    paste0(
      "Datové soubory nebyly nalezeny. Otevřete projekt L10_praktikum ",
      "a zkontrolujte, že oba soubory CSV leží v podsložce data ",
      "a mají nezměněná jména."
    ),
    call. = FALSE
  )
}
data_ostrovy <-
  read.csv(file = soubor_ostrovy)
data_tucnaci <-
  read.csv(file = soubor_tucnaci)

# data_ostrovy: jeden řádek představuje jeden ostrov Galapág (30 ostrovů).
# Proměnné: ostrov, pocet_druhu (druhy rostlin), pocet_endemitu (druhy
# rostlin, které rostou jen na Galapágách), plocha_km2, nejvyssi_bod_m,
# vzdalenost_nejblizsi_km, vzdalenost_santa_cruz_km
# a plocha_sousedniho_km2.
# Zdroj: Johnson a Raven (1973), Science 179: 893–895; balíček faraway, GPL.
#
# data_tucnaci: jeden řádek představuje jednoho dospělého tučňáka ze
# souostroví Palmer v Antarktidě (344 tučňáků tří druhů). Proměnné:
# druh, ostrov, delka_zobaku_mm, hloubka_zobaku_mm, delka_kridla_mm,
# hmotnost_tela_g, pohlavi a rok měření.
# Zdroj: palmerpenguins 0.1.1 (K. Gorman, Palmer Station LTER), CC0.

#----------------------------------------------------------#
# Připomenutí: pět kontrol lineárního modelu -----
#----------------------------------------------------------#

#--------------------------------------------------#
## Pět kontrol -----
#--------------------------------------------------#
# Po každém lineárním modelu projdeme pět kontrol. Řadíme je od
# nejdůležitější:
# - tvar vztahu: v grafu residuí (odhadnuté hodnoty na ose x, residua na
#   ose y) leží body ve vodorovném pásu kolem nuly. Oblouk znamená, že
#   model nevystihuje tvar vztahu.
# - nezávislost: z grafů ji nepoznáme. Posuzujeme, jak data vznikla:
#   je jedinec měřen opakovaně? Jsou si pozorování blízká v prostoru,
#   v čase nebo příbuzností?
# - rozptyl: pás residuí je všude stejně široký. Vějíř, který se
#   rozšiřuje doprava, znamená, že rozptyl roste s odhadnutou hodnotou.
# - normalita: histogram residuí má tvar jednoho souměrného zvonu a body
#   v Q–Q grafu leží blízko přímky. Shapiro–Wilkův test čteme až po
#   grafech a s ohledem na počet pozorování.
# - vliv: Cookova vzdálenost. Několik hodnot těsně nad čarou 4/n je
#   běžné; varováním je hodnota mnohonásobně vyšší než ostatní. Vlivné
#   pozorování není samo o sobě chybou a nevyřazujeme ho.
# Normalita residuí stojí mezi předpoklady na konci, protože pro odhad
# sklonu a interceptu má nejmenší význam. Vliv není předpoklad modelu:
# je to samostatná kontrola, aby závěr nestál na jediném pozorování,
# a proto je v seznamu poslední.

#--------------------------------------------------#
## Čtyři kontrolní grafy -----
#--------------------------------------------------#
# Grafy a funkce, které je nakreslí:
# - graf residuí: plot() s fitted() na ose x a residuals() na ose y,
#   vodorovná čára v nule abline() a vyhlazená křivka lowess() (ukázka
#   před úlohou U01);
# - histogram residuí: hist();
# - Q–Q graf residuí: qqnorm() a do něj přímka qqline();
# - Cookova vzdálenost: cooks.distance(), graf svislých úseček plot()
#   s type = "h" a čára 4/n pomocí abline().
# Kód grafů napíšete v úloze U01. U dalších modelů ho zkopírujte a jen
# vyměňte jméno modelu; stejně budete postupovat ve vlastní práci.

#--------------------------------------------------#
## Kontrolní seznam -----
#--------------------------------------------------#
# V hlavních úlohách vás zadání vyzve: „vyplňte celý kontrolní seznam“.
# Myslí se tento rámeček. Zkopírujte ho celý do svého řešení pod řádek
# „Vaše řešení“, doplňte jméno modelu a ke každé kontrole napište verdikt
# (splněno, sporné, porušeno, nebo nevíme) a jeden důkaz, například „pás
# bez oblouku“ nebo „největší Cookova vzdálenost 0,05“.
#
# ======================================================
# KONTROLNÍ SEZNAM        model:
# ------------------------------------------------------
# tvar vztahu:   verdikt:           důkaz:
# nezávislost:   verdikt:           důkaz:
# rozptyl:       verdikt:           důkaz:
# normalita:     verdikt:           důkaz:
# vliv:          verdikt:           důkaz:
# ======================================================
#
# Celý seznam vyplňujete jen u modelu, který v úloze nakonec vyberete.
# U kandidáta, kterého zamítnete, stačí graf residuí a jeden řádek:
# který problém v něm vidíte.

#----------------------------------------------------------#
# Hlavní úlohy -----
#----------------------------------------------------------#

#--------------------------------------------------#
## Proč přímka ostrovům nestačila? -----
#--------------------------------------------------#
# Na přednášce jsme počet druhů rostlin na ostrovech Galapág popsali
# přímkou a pak mocninným vztahem. Stejné kroky teď uděláte sami
# a ke každému modelu zapíšete pět kontrol.
#
# Ukázka: přímka a její graf residuí. Označte všechny řádky a spusťte je.
mod_ostrovy_primka <-
  lm(
    formula = pocet_druhu ~ plocha_km2,
    data = data_ostrovy
  )

# Graf residuí: odhadnuté hodnoty na ose x, residua na ose y
plot(
  x = fitted(object = mod_ostrovy_primka),
  y = residuals(object = mod_ostrovy_primka),
  xlab = "Odhadnutý počet druhů",
  ylab = "Residuum (druhy)"
)
abline(
  h = 0,
  lty = 2
)
# Funkce lowess() spočítá vyhlazenou křivku, která sleduje průběh
# residuí zleva doprava. Oblouk se v ní ukáže snáz než v samotných bodech.
lines(
  lowess(
    x = fitted(object = mod_ostrovy_primka),
    y = residuals(object = mod_ostrovy_primka)
  ),
  col = "orange",
  lwd = 2
)

#----------------------------------------#
### Úloha | L10-U01 -----
#----------------------------------------#

# Zadání:
# Pracujte s data_ostrovy a s mod_ostrovy_primka z ukázky.
# 1. Nakreslete histogram plochy ostrovů v km², histogram plochy
#    v hektarech (plocha_km2 * 100) a histogram logaritmu plochy. Do
#    komentáře zapište, která úprava změnila tvar rozdělení.
# 2. K mod_ostrovy_primka nakreslete Cookovy vzdálenosti s čarou 4/n.
#    Spolu s grafem residuí z ukázky to k zamítnutí přímky stačí; jedním
#    řádkem zapište, kterými kontrolami neprošla.
# 3. Vytvořte mod_ostrovy_mocninny: log(pocet_druhu) ~ log(plocha_km2).
#    Nakreslete pro něj všechny čtyři kontrolní grafy (graf residuí
#    a Cookovy vzdálenosti zkopírujte a vyměňte jméno modelu; histogram
#    a Q–Q graf residuí napište nově), spusťte shapiro.test() na jeho
#    residua a vyplňte celý kontrolní seznam (rámeček v části Kontrolní
#    seznam na začátku skriptu).
# 4. Spočítejte 95% interval spolehlivosti sklonu mod_ostrovy_mocninny.
#    Sklon i obě meze převeďte na násobek počtu druhů pro desetkrát větší
#    ostrov: 10 umocněné na sklon.

# Vaše řešení:


# Nápověda 1:
# Úprava, která jen násobí nebo posouvá všechny hodnoty stejně, změní
# čísla na ose, ale ne tvar histogramu. U modelu posuzujete grafy
# residuí, ne tvar samotné plochy.
#
# Nápověda 2:
# Histogramy nakreslí hist() s argumentem x. Q–Q graf nakreslí qqnorm()
# a přímku do něj qqline(), obě s argumentem y = residua modelu.
# Cookovy vzdálenosti vrátí cooks.distance(); kreslete je plot()
# s type = "h" a čáru přidejte abline() s h = 4 / nobs(object = ...).
# Interval sklonu vypíše confint(); násobek spočítáte operátorem ^,
# například 10^sklon.
#
# Očekávaný výsledek:
# Histogram plochy v km² i v hektarech má stejný tvar: 29 ostrovů leží
# v prvním sloupci a Isabela daleko vpravo; liší se jen čísla na ose
# (hektary mění jen měřítko). Histogram logaritmu plochy je přibližně
# souměrný (logaritmus mění tvar). Šikmý prediktor sám o sobě problém
# není; napovídá ale, že vztah může být násobný.
# Přímka: většina malých ostrovů leží pod nulou, větší ostrovy vysoko nad
# ní a Isabela vpravo opět pod ní (oblouk); rozptyl roste doprava
# (vějíř); Isabela má Cookovu vzdálenost asi 113, mnohonásobně víc než
# ostatní. Přímka tedy neprošla kontrolou tvaru, rozptylu ani vlivu.
# Mocninný vztah: pás bez oblouku a bez vějíře, histogram přibližně
# souměrný, Q–Q graf blízko přímky, p asi 0,59, největší Cookova
# vzdálenost asi 0,14 (Enderby, jediný ostrov těsně nad čarou 4/n asi
# 0,13). Verdikty: tvar, rozptyl, normalita a vliv splněno; nezávislost
# sporné, protože ostrovy jednoho souostroví si vyměňují semena
# a sdílejí historii. Sklon asi 0,39 (95% interval asi 0,30 až 0,47);
# desetkrát větší ostrov má typicky asi 2,45krát víc druhů (asi 2,0 až
# 3,0krát), stejně jako na přednášce.
#
# Interpretace:
# Proč převod na hektary nepomohl, ale logaritmus ano? Co bylo
# skutečným problémem přímky: šikmá plocha, nebo tvar vztahu?

#--------------------------------------------------#
## Jak vypadá model, který kontrolami projde? -----
#--------------------------------------------------#
# Hmotnost tučňáků kroužkových (druh Adelie) popíšeme délkou křídla.
# Uvidíte, jak vypadají kontroly bez výrazného problému.
#
# Jak data vznikla: tučňáci byli odchyceni na začátku hnízdění, vždy oba
# dospělí z jednoho hnízda. V tabulce tedy jsou dvojice partnerů, i když
# číslo hnízda v ní nemáme. Tučňáci kroužkoví navíc pocházejí ze tří
# ostrovů a ze tří let.
#
# Ukázka: tabulka jen s tučňáky kroužkovými. Označte řádek a spusťte ho.
data_adelie <-
  data_tucnaci[data_tucnaci$druh == "Adelie", ]
# Tabulka data_adelie má 152 řádků, ale u jednoho tučňáka chybí hmotnost
# i délka křídla. Funkce lm() takový řádek vynechá, takže model stojí na
# 151 tučňácích; nobs() vrátí právě 151.
#
# Centrování znáte z přednášky: od každé hodnoty odečteme průměr. Nový
# sloupec má průměr nula, ale stejný tvar rozdělení jako původní.

#----------------------------------------#
### Úloha | L10-U02 -----
#----------------------------------------#

# Zadání:
# Pracujte s data_adelie.
# 1. Vytvořte mod_adelie: hmotnost_tela_g ~ delka_kridla_mm. Nakreslete
#    čtyři kontrolní grafy, spusťte shapiro.test() na residua a vyplňte
#    celý kontrolní seznam ze začátku skriptu. Nezávislost posuďte podle
#    popisu dat výše.
# 2. Do data_adelie přidejte sloupec kridlo_centrovane: délka křídla
#    minus její průměr. Vytvořte mod_adelie_centrovany:
#    hmotnost_tela_g ~ kridlo_centrovane.
# 3. Porovnejte koeficienty obou modelů funkcí coef() a rozsah jejich
#    residuí funkcí range().

# Vaše řešení:


# Nápověda 1:
# Grafy nakreslíte stejným kódem jako v U01, jen s jiným modelem.
# Centrování posune osu x tak, že nula leží v průměrné délce křídla.
# Ptejte se, co se tím stane se sklonem, s interceptem a s residui.
#
# Nápověda 2:
# Průměr délky křídla spočítá mean() s argumentem na.rm = TRUE, protože
# jedna hodnota chybí. Nový sloupec vytvoříte zápisem
# data_adelie$kridlo_centrovane <- ... jako rozdíl sloupce a průměru.
#
# Očekávaný výsledek:
# mod_adelie: graf residuí je vodorovný pás kolem nuly bez oblouku a bez
# vějíře; histogram je přibližně souměrný, body Q–Q grafu leží blízko
# přímky, p asi 0,23. Největší Cookova vzdálenost je asi 0,05; nad čarou
# 4/n (asi 0,026) leží 6 tučňáků, ale žádný nevyčnívá. Verdikty: tvar,
# rozptyl, normalita a vliv splněno. Nezávislost: sporné, protože
# partneři z jednoho hnízda sdílejí místo i potravu a tučňáci z jednoho
# ostrova nebo roku zažili stejné podmínky. (Ve skriptech mají tučňáci
# u nezávislosti verdikt „nevíme“, protože tam popis vzniku dat chyběl.)
# Po centrování: sklon zůstal asi 32,8 g na mm, intercept se změnil asi
# z -2536 g na 3701 g a rozsah residuí je u obou modelů stejný; residua
# jsou úplně stejná, takže i všechny kontroly dopadnou stejně. Intercept
# -2536 g popisuje nesmyslného tučňáka s křídlem dlouhým 0 mm, intercept
# 3701 g tučňáka s průměrnou délkou křídla (asi 190 mm).
#
# Interpretace:
# Proč centrování nezmění žádnou z pěti kontrol, kdežto logaritmus v U01
# změnil všechny? Proč nezávislost nelze posoudit z žádného ze čtyř
# grafů?

#--------------------------------------------------#
## Jaký tvar má vztah objemu dřeva a průměru kmene? -----
#--------------------------------------------------#
# Lesníci odhadují objem dřeva z průměru kmene, který se snadno změří.
# Kmen je zhruba válec a objem válce roste s druhou mocninou průměru.
# Z biologie a geometrie proto plynou tři kandidátní modely:
# - přímka: objem_m3 ~ prumer_cm (každý cm průměru přidá stejný objem);
# - kvadratický člen: objem_m3 ~ prumer_cm + I(prumer_cm^2) (objem roste
#   s druhou mocninou průměru); I() říká R, aby prumer_cm^2 spočítalo
#   jako obyčejnou druhou mocninu;
# - mocninný vztah: log(objem_m3) ~ log(prumer_cm) (objem roste jako
#   průměr na nějaký exponent; exponent model odhadne).
#
# Ukázka: 31 pokácených stromů střemchy pozdní (Prunus serotina; v Česku
# invazní druh), tabulka trees, která je součástí R. Jednotky převedeme
# z palců a stop na cm, m a m³. Označte všechny řádky a spusťte je.
data_stremcha <-
  data.frame(
    prumer_cm = trees$Girth * 2.54,
    vyska_m = trees$Height * 0.3048,
    objem_m3 = trees$Volume * 0.0283168
  )
# Jeden řádek představuje jeden strom. Sloupec Girth v původní tabulce
# je ve skutečnosti průměr kmene, měřený ve výšce 1,37 m. Dokumentace
# dat neuvádí, jak byly stromy vybrány.

#----------------------------------------#
### Úloha | L10-U03 -----
#----------------------------------------#

# Zadání:
# Pracujte s data_stremcha.
# 1. Nakreslete bodový graf objemu (osa y) proti průměru kmene (osa x).
# 2. Vytvořte tři kandidáty z textu výše: mod_stremcha_primka,
#    mod_stremcha_kvadraticky a mod_stremcha_log. U každého nakreslete
#    graf residuí a jedním řádkem zapište, co ukazuje.
# 3. Porovnejte AIC kandidátů, u kterých je to dovoleno.
# 4. Vyberte kandidáta, nakreslete pro něj zbylé tři kontrolní grafy
#    a vyplňte celý kontrolní seznam ze začátku skriptu.
# 5. Spočítejte 95% interval spolehlivosti sklonu mod_stremcha_log
#    a porovnejte ho s exponentem 2 pro válec.

# Vaše řešení:


# Nápověda 1:
# AIC smíme porovnat jen u modelů se stejnou odezvou na stejných
# pozorováních. Pokud kontrolami projde víc kandidátů, rozhoduje,
# který z nich dává biologicky srozumitelnou odpověď na otázku.
#
# Nápověda 2:
# AIC vypíše AIC(object = ...). Sklon mocninného vztahu je koeficient
# u log(prumer_cm) a jeho interval najdete ve stejném řádku výstupu
# confint().
#
# Očekávaný výsledek:
# Přímka: residua tvoří oblouk; tenké a nejtlustší stromy leží nad
# nulou, středně tlusté pod ní. Kvadratický člen i mocninný vztah
# nechávají vodorovný pás bez oblouku. AIC: přímka asi -39,3, kvadratický
# člen asi -53,5; kvadratický člen je výrazně lepší. Mocninný vztah má
# jinou odezvu, jeho AIC do srovnání nepatří. Kontrolami projde
# kvadratický člen i mocninný vztah; pro výklad je vhodnější mocninný
# vztah, protože jeho sklon přímo říká, jakou mocninou objem roste.
# Mocninný vztah: histogram přibližně souměrný, p asi 0,63, největší
# Cookova vzdálenost asi 0,08, nad čarou 4/n žádný strom. Verdikty:
# tvar, rozptyl, normalita a vliv splněno; nezávislost nevíme (výběr
# stromů není popsán). Sklon asi 2,20, 95% interval asi 2,02 až 2,38.
#
# Interpretace:
# Interval sklonu leží těsně nad 2. Proč by objem mohl růst o něco
# rychleji, než odpovídá válci se stejnou výškou? Podívejte se na sloupec
# vyska_m.

#--------------------------------------------------#
## Kolik kuřat vlastně máme? -----
#--------------------------------------------------#
# Ukázka: pokus s krmením kuřat (tabulka ChickWeight, součást R; Crowder
# a Hand 1990). Kuřata dostávala jednu ze čtyř diet a vážila se od
# narození každý druhý den až do 21. dne. Označte všechny řádky
# a spusťte je.
data_kurata <-
  data.frame(
    hmotnost_g = ChickWeight$weight,
    den = ChickWeight$Time,
    kure = factor(x = as.character(ChickWeight$Chick)),
    dieta = ChickWeight$Diet
  )
# Jeden řádek představuje jedno vážení jednoho kuřete. Sloupec kure je
# číslo kuřete, uložené jako faktor, aby fungoval jako skupina.

#----------------------------------------#
### Úloha | L10-U04 -----
#----------------------------------------#

# Zadání:
# Pracujte s data_kurata.
# 1. Spočítejte počet řádků tabulky a počet různých kuřat.
# 2. Vytvořte mod_kurata: hmotnost_g ~ den a nakreslete čtyři kontrolní
#    grafy.
# 3. Nakreslete krabicový graf residuí mod_kurata podle kuřete (osa x:
#    kuře) a přidejte vodorovnou čáru v nule.
# 4. Vyplňte celý kontrolní seznam ze začátku skriptu. U nezávislosti
#    uveďte jako důkaz výsledky kroků 1 a 3.

# Vaše řešení:


# Nápověda 1:
# Pokud jsou pozorování nezávislá, residua jednoho kuřete by měla ležet
# náhodně nad i pod nulou. Pokud kuře roste celý pokus rychleji nebo
# pomaleji než průměr, budou jeho residua převážně na jedné straně.
#
# Nápověda 2:
# Počet různých kuřat zjistíte spojením funkcí unique() a length().
# Krabicový graf nakreslí boxplot() s formulí, ve které stojí residua
# modelu vlevo a sloupec kure vpravo od vlnovky; nulu přidá abline()
# s argumentem h.
#
# Očekávaný výsledek:
# Tabulka má 578 řádků, ale jen 50 kuřat; 45 z nich bylo zváženo
# dvanáctkrát. Graf residuí: výrazný vějíř, rozptyl roste s věkem, a jen
# mírné prohnutí. Q–Q graf má dlouhé chvosty, p < 0,001. Nad čarou 4/n
# leží 49 vážení, ale při 578 pozorováních je čára velmi nízko (asi
# 0,007) a žádné vážení nevyčnívá (největší Cookova vzdálenost asi 0,05).
# V krabicovém grafu většina krabic neprotíná nulu: u mnoha kuřat leží
# většina residuí na jedné straně nuly. Verdikty: tvar sporné,
# nezávislost porušeno, rozptyl porušeno, normalita porušeno, vliv
# splněno.
#
# Interpretace:
# Kolik nezávislých kousků informace o růstu kuřat data nesou: 578, nebo
# spíš 50? Proč by žádná transformace odezvy problém s nezávislostí
# nevyřešila? Modely pro opakovaná měření stejných jedinců poznáte
# v jedné z dalších lekcí.

#----------------------------------------------------------#
# Jak počet endemitů souvisí s plochou ostrova? -----
#----------------------------------------------------------#
# Vracíme se k ostrovům z úlohy U01. Endemité jsou druhy, které rostou
# jen na Galapágách. Řídí se jejich počet plochou ostrova stejně jako
# počet všech druhů? V této závěrečné úloze projdete celý postup sami.

#----------------------------------------#
### Úloha | L10-U05 -----
#----------------------------------------#

# Zadání:
# Pracujte s data_ostrovy (30 ostrovů); odezva je pocet_endemitu.
# 1. Než začnete, zapište do komentáře, jaký tvar vztahu k ploše čekáte.
# 2. Nakreslete bodový graf počtu endemitů proti ploše ostrova.
# 3. Vytvořte tři kandidáty a u každého nakreslete graf residuí; jedním
#    řádkem zapište hlavní problém:
#
#      mod_endemiti_primka:     pocet_endemitu ~ plocha_km2
#      mod_endemiti_log_plochy: pocet_endemitu ~ log(plocha_km2)
#      mod_endemiti_odmocnina:  sqrt(pocet_endemitu) ~ log(plocha_km2)
#
# 4. Proč nelze použít mocninný vztah
#    log(pocet_endemitu) ~ log(plocha_km2) jako v U01? Najděte ostrov,
#    který to způsobí.
# 5. Pro kandidáta, kterého vyberete, nakreslete zbylé tři kontrolní
#    grafy a vyplňte celý kontrolní seznam ze začátku skriptu.
# 6. Spočítejte 95% interval sklonu vybraného kandidáta. Pak spočítejte
#    predikci pro ostrov o ploše 1 km² a 100 km² i s 95% predikčním
#    intervalem (rozsah pro jeden nový ostrov). Model předpovídá
#    odmocninu počtu endemitů, proto predikci i obě meze intervalu
#    umocněte na druhou.
# 7. Napište závěr dvěma větami: jak počet endemitů roste s plochou
#    (alespoň jedno číslo) a jaké je hlavní omezení závěru.

# Vaše řešení:


# Nápověda 1:
# Logaritmus plochy narovná zakřivení, které způsobují obrovské rozdíly
# v ploše ostrovů. Rozptyl velkých počtů ale zmenší jen úprava odezvy.
# Kandidáty s různou odezvou neporovnávejte pomocí AIC; rozhodují
# kontroly a biologie.
#
# Nápověda 2:
# Ostrov bez endemitů vyberete ze sloupce ostrov hranatými závorkami
# s podmínkou na sloupec pocet_endemitu. Predikce vrátí predict()
# s argumentem newdata, tabulkou se sloupcem plocha_km2 a hodnotami 1
# a 100. Argument interval = "prediction" přidá meze pro jeden nový
# ostrov (podobně jako interval = "confidence" v lekci o nejistotě).
# Celý výsledek umocníte na druhou operátorem ^.
#
# Očekávaný výsledek:
# Přímka: vějíř a vliv Isabely (Cookova vzdálenost asi 107).
# Logaritmus plochy: residua stále tvoří oblouk a doprava se rozšiřují
# (vějíř).
# Odmocnina: pás bez vějíře jen s mírným prohnutím, histogram bez dlouhých
# chvostů, p asi 0,22, největší Cookova vzdálenost asi 0,19 (Santa Cruz).
# Verdikty: tvar sporné (mírné prohnutí), rozptyl, normalita a vliv
# splněno, nezávislost sporné (ostrovy jednoho souostroví si vyměňují
# semena a sdílejí historii). Nejlépe tedy obstojí odmocnina.
# Logaritmovat nelze, protože Daphne Minor nemá žádného endemita a log(0)
# není konečné číslo. Sklon odmocninového modelu je asi 0,67 (95% interval
# asi 0,55 až 0,79); udává změnu odmocniny počtu endemitů na jednotku
# logaritmu plochy, není to násobek. Predikce: asi 11 endemitů pro ostrov
# o ploše 1 km² (predikční interval asi 1 až 32) a asi 42 pro 100 km²
# (asi 17 až 77). Jednotlivé ostrovy se tedy od typické hodnoty mohou
# výrazně lišit.
#
# Interpretace:
# Proč u endemitů nestačil stejný model jako u všech druhů v U01? Co by
# se stalo se závěrem, kdybyste kontroly vynechali a použili přímku?

#----------------------------------------------------------#
# Úlohy navíc -----
#----------------------------------------------------------#

#--------------------------------------------------#
## Může jeden slon rozhodnout o celé přímce? -----
#--------------------------------------------------#
# Ukázka: průměrná hmotnost těla a mozku 62 druhů suchozemských savců
# (tabulka mammals z balíčku MASS, který se instaluje spolu s R;
# Allison a Cicchetti 1976). Kontrola na začátku ověří, že balíček máte;
# když chybí, zastaví se a vypíše, co dělat. Označte všechny řádky
# a spusťte je.
if (
  !requireNamespace(
    package = "MASS",
    quietly = TRUE
  )) {
  stop(
    "Chybí balíček MASS. Přeinstalujte R, nebo požádejte o pomoc.",
    call. = FALSE
  )
}
data_savci <-
  data.frame(
    druh = rownames(MASS::mammals),
    hmotnost_tela_kg = MASS::mammals$body,
    hmotnost_mozku_g = MASS::mammals$brain
  )
# Jeden řádek představuje jeden druh; hodnoty jsou průměry druhu.
# Anglické názvy druhů jsou ve sloupci druh.

#----------------------------------------#
### Úloha navíc | L10-N01 -----
#----------------------------------------#

# Zadání:
# Pracujte s data_savci.
# 1. Nakreslete bodový graf hmotnosti mozku (osa y) proti hmotnosti těla
#    (osa x).
# 2. Vytvořte mod_savci_primka: hmotnost_mozku_g ~ hmotnost_tela_kg,
#    nakreslete čtyři kontrolní grafy a jedním řádkem zapište hlavní
#    problém.
# 3. Vypište názvy druhů, jejichž Cookova vzdálenost leží nad čarou 4/n.
# 4. Vytvořte mod_savci_log: log(hmotnost_mozku_g) ~ log(hmotnost_tela_kg),
#    zkontrolujte ho a spočítejte 95% interval spolehlivosti sklonu.

# Vaše řešení:


# Nápověda 1:
# Hmotnosti savců se liší o mnoho řádů, od myší po slony. Na původních
# osách proto o přímce rozhoduje několik obřích druhů. Logaritmus převádí
# násobky na stejné kroky a druhy rozprostře po celé ose.
#
# Nápověda 2:
# Cookovy vzdálenosti uložte jako vec_cook_savci pomocí cooks.distance().
# Názvy vyberete ze sloupce data_savci$druh hranatými závorkami
# s podmínkou, která porovná vec_cook_savci s hranicí 4/n.
#
# Očekávaný výsledek:
# Přímka: většina druhů leží namačkaná u nuly; v grafu residuí vějíř,
# v Q–Q grafu dlouhé chvosty, p < 0,001. Slon africký (African elephant)
# má Cookovu vzdálenost asi 131, nad čarou 4/n (asi 0,065) leží ještě slon
# indický (Asian elephant, asi 3,2) a člověk (Human). Log–log model: pás
# bez vějíře, p asi 0,53, největší Cookova vzdálenost asi 0,12 (člověk).
# Sklon asi 0,75, 95% interval asi 0,69 až 0,81. Nezávislost: sporné,
# protože příbuzné druhy (například oba sloni) jsou si podobné díky
# společnému původu.
#
# Interpretace:
# Sklon 0,75 znamená, že dvakrát těžší savec má typicky asi 2^0,75, tedy
# asi 1,68krát těžší mozek. Roste mozek s tělem rychleji, nebo pomaleji
# než přímo úměrně? Proč nebylo řešením slona afrického z dat vyřadit?

#--------------------------------------------------#
## Mají všechny postřiky stejný rozptyl? -----
#--------------------------------------------------#
# Ukázka: polní pokus se šesti insekticidy A–F (tabulka InsectSprays,
# součást R; Beall 1942). Každý postřik dostalo 12 pokusných ploch; po
# postřiku se na každé ploše spočítal hmyz. Označte všechny řádky
# a spusťte je.
data_postriky <-
  data.frame(
    pocet_hmyzu = InsectSprays$count,
    postrik = InsectSprays$spray
  )
# Jeden řádek představuje jednu pokusnou plochu. Dokumentace dat neuvádí,
# jak byly plochy na poli rozmístěny.

#----------------------------------------#
### Úloha navíc | L10-N02 -----
#----------------------------------------#

# Zadání:
# Pracujte s data_postriky.
# 1. Nakreslete krabicový graf počtu hmyzu podle postřiku.
# 2. Vytvořte mod_postriky: pocet_hmyzu ~ postrik, nakreslete graf
#    residuí a jedním řádkem zapište hlavní problém.
# 3. Spočítejte, na kolika plochách byl počet hmyzu nulový, a spusťte
#    log(x = 0). Proč nelze počty hmyzu logaritmovat?
# 4. Vytvořte mod_postriky_odmocnina: sqrt(pocet_hmyzu) ~ postrik,
#    nakreslete čtyři kontrolní grafy a vyplňte celý kontrolní seznam
#    ze začátku skriptu.

# Vaše řešení:


# Nápověda 1:
# Rozptyl porovnáte mezi skupinami: u postřiků s malými počty hmyzu
# i u postřiků s velkými. V grafu residuí tvoří každý postřik svislý
# sloupec bodů nad svou odhadnutou hodnotou (průměrem skupiny).
#
# Nápověda 2:
# Krabicový graf nakreslí boxplot() s formulí počet ~ postřik a argumentem
# data. Nulové plochy spočítá sum() z porovnání sloupce pocet_hmyzu
# s nulou (operátor ==). Vyhlazená křivka lowess() u modelu jen se
# skupinami na okrajích kolísá a o tvaru vztahu tu nic neříká; sledujte
# šířku sloupců bodů.
#
# Očekávaný výsledek:
# V krabicovém grafu mají postřiky C, D a E málo hmyzu a úzké krabice,
# postřiky A, B a F hodně hmyzu a široké krabice. Graf residuí ukazuje
# vějíř: sloupce vpravo jsou asi dvaapůlkrát širší. Oblouk u modelu jen
# se skupinami vzniknout nemůže, protože průměr residuí v každé skupině je
# nula. Nulový počet hmyzu mají 2 plochy a log(0) není konečné číslo
# (-Inf). Po odmocnině jsou sloupce residuí podobně široké, p asi 0,68
# a největší Cookova vzdálenost asi 0,08. Verdikty pro odmocninu: tvar,
# rozptyl, normalita i vliv splněno; nezávislost nevíme (rozmístění ploch
# na poli není popsáno).
#
# Interpretace:
# Proč u počtů jedinců roste rozptyl s průměrem? Představte si plochu,
# kde je hmyzu průměrně 2, a plochu, kde je ho průměrně 15. Modely, které
# s počty pracují přímo, poznáte v jedné z dalších lekcí.

#--------------------------------------------------#
## Najdete skutečná residua? -----
#--------------------------------------------------#
# Je oblouk v residuích přímky pro stromy z U03 skutečný, nebo by vznikl
# i náhodou? Vytvoříme 10 grafů residuí: 9 z dat, která přímka popisuje
# přesně (simulace z modelu), a jeden se skutečnými stromy. Pokud
# skutečný graf mezi simulovanými poznáte, vzor v něm není náhoda.
#
# Ukázka: soubor grafů. Ukázka znovu odhadne přímku z úlohy U03
# a potřebuje balíček lattice, který se instaluje spolu s R. Označte
# všechny řádky a spusťte je. Funkce simulate() vytvoří nové objemy podle
# přímky a jejího rozptylu; for opakuje stejné kroky pro panely 1 až 10.
if (
  !requireNamespace(
    package = "lattice",
    quietly = TRUE
  )) {
  stop(
    "Chybí balíček lattice. Přeinstalujte R, nebo požádejte o pomoc.",
    call. = FALSE
  )
}
mod_stremcha_lineup <-
  lm(
    formula = objem_m3 ~ prumer_cm,
    data = data_stremcha
  )
set.seed(seed = 900723)
data_simulace <-
  simulate(
    object = mod_stremcha_lineup,
    nsim = 10
  )
pozice_skutecnych <-
  sample(
    x = 10,
    size = 1
  )
data_lineup <- data.frame()
for (cislo in 1:10) {
  if (
    cislo == pozice_skutecnych) {
    vec_objem <- data_stremcha$objem_m3
  } else {
    vec_objem <- data_simulace[[cislo]]
  }
  mod_panel <-
    lm(formula = vec_objem ~ data_stremcha$prumer_cm)
  data_lineup <-
    rbind(
      data_lineup,
      data.frame(
        panel = cislo,
        odhad = fitted(object = mod_panel),
        residuum = residuals(object = mod_panel)
      )
    )
}
lattice::xyplot(
  residuum ~ odhad | factor(panel),
  data = data_lineup,
  layout = c(5, 2),
  as.table = TRUE,
  abline = list(h = 0, lty = 2),
  xlab = "Odhadnutý objem (m³)",
  ylab = "Residuum (m³)"
)

#----------------------------------------#
### Úloha navíc | L10-N03 -----
#----------------------------------------#

# Zadání:
# Prohlédněte si 10 grafů z ukázky výše.
# 1. Do komentáře zapište číslo panelu, o kterém si myslíte, že ukazuje
#    skutečné stromy, a čím se od ostatních liší.
# 2. Teprve potom vypište pozice_skutecnych a porovnejte.

# Vaše řešení:


# Nápověda 1:
# Simulované panely vznikly z modelu, který tvar vztahu vystihuje
# přesně. Hledejte panel se vzorem, který model nepředpokládá.
#
# Nápověda 2:
# Prohlédněte si, zda body v některém panelu tvoří oblouk: na okrajích
# nad nulou, uprostřed pod ní. Pozici vypíšete prostým spuštěním
# pozice_skutecnych.
#
# Očekávaný výsledek:
# Skutečný panel ukazuje oblouk z U03 a navíc jeden bod vysoko vpravo
# (nejtlustší strom). Náhodou by skutečný panel trefil jen 1 z 10 lidí.
#
# Interpretace:
# Proč je tento postup poctivější než pohled na jediný graf residuí? Co
# by znamenalo, kdyby skutečný panel nikdo nepoznal?

#--------------------------------------------------#
## Test normality a velikost výběru -----
#--------------------------------------------------#
# Ukázka: dva výběry se stejným mírně pravostranně šikmým tvarem
# (simulovaná data), 20 a 2000 hodnot. Liší se jen počtem hodnot.
# Označte všechny řádky a spusťte je.
set.seed(seed = 900723)
vec_mirne_20 <-
  exp(
    x = rnorm(
      n = 20,
      mean = 0,
      sd = 0.25
    )
  )
set.seed(seed = 900723)
vec_mirne_2000 <-
  exp(
    x = rnorm(
      n = 2000,
      mean = 0,
      sd = 0.25
    )
  )

#----------------------------------------#
### Úloha navíc | L10-N04 -----
#----------------------------------------#

# Zadání:
# Pracujte s vec_mirne_20 a vec_mirne_2000 z ukázky výše.
# 1. Na oba vektory použijte shapiro.test().
# 2. Nakreslete jejich Q–Q grafy s referenční přímkou.
# 3. Do komentáře porovnejte p-hodnoty a Q–Q grafy obou výběrů.

# Vaše řešení:


# Nápověda 1:
# Oba výběry vznikly stejným receptem, takže mají stejně mírnou šikmost.
# Liší se jen počtem hodnot, se kterým test pracuje.
#
# Nápověda 2:
# Funkci shapiro.test() předejte každý vektor zvlášť jako argument x.
# Q–Q graf nakreslíte qqnorm() a qqline() s argumentem y.
#
# Očekávaný výsledek:
# Pro 20 hodnot je p asi 0,21, pro 2000 hodnot je p < 0,001, přestože
# obě skupiny vznikly stejným receptem se stejnou mírnou šikmostí.
#
# Interpretace:
# Proč výsledek testu normality vždy čteme spolu s Q–Q grafem a počtem
# pozorování? Co to znamená pro kuřata z U04 (578 vážení) a pro ostrovy
# z U01 a U05 (30 ostrovů)?

#--------------------------------------------------#
## Má růst larev teplotní optimum? -----
#--------------------------------------------------#
# Larvy hmyzu rostou nejrychleji při určité teplotě. Za chladu je
# metabolismus pomalý, za horka se larvy přehřívají. Takový vztah má
# vrchol (optimum). Logaritmus ho nevystihne, protože jen ohýbá rostoucí
# křivku, ale nedokáže ji otočit dolů. Vrchol umí popsat kvadratický
# člen.
#
# Ukázka: 60 larev chovaných při teplotách 10–35 °C (simulovaná data).
# Denní přírůstek hmotnosti v mg je parabola s vrcholem ve 24 °C plus
# náhodná odchylka. Označte všechny řádky a spusťte je.
set.seed(seed = 900723)
vec_teplota <-
  runif(
    n = 60,
    min = 10,
    max = 35
  )
vec_rust <-
  -12 + 2.4 * vec_teplota - 0.05 * vec_teplota^2 +
  rnorm(
    n = 60,
    mean = 0,
    sd = 1.5
  )
data_larvy <-
  data.frame(
    teplota_c = vec_teplota,
    rust_mg = vec_rust
  )
# Jeden řádek tabulky data_larvy představuje jednu larvu.
#
# Parabolu zapisujeme jako odezva = β̂₀ + β̂₁ × x + β̂₂ × x². V R výpisu
# modelu je β̂₀ řádek (Intercept), β̂₁ řádek teplota_c (koeficient u x)
# a β̂₂ řádek I(teplota_c^2) (koeficient u x²). Vrchol paraboly leží
# v bodě x = -β̂₁ / (2 × β̂₂).

#----------------------------------------#
### Úloha navíc | L10-N05 -----
#----------------------------------------#

# Zadání:
# Pracujte s data_larvy z ukázky výše.
# 1. Nakreslete bodový graf růstu (osa y) proti teplotě (osa x).
# 2. Vytvořte tři modely a u každého nakreslete graf residuí:
#
#      mod_larvy_primka:      rust_mg ~ teplota_c
#      mod_larvy_kvadraticky: rust_mg ~ teplota_c + I(teplota_c^2)
#      mod_larvy_log:         log(rust_mg) ~ log(teplota_c)
#
# 3. Který model odstranil oblouk v residuích? Porovnejte AIC přímky
#    a kvadratického modelu.
# 4. Z koeficientů kvadratického modelu spočítejte teplotní optimum
#    a porovnejte ho s 24 °C z receptu.

# Vaše řešení:


# Nápověda 1:
# Optimum spočítáte ze dvou koeficientů kvadratického modelu: z β̂₁
# (řádek teplota_c) a z β̂₂ (řádek I(teplota_c^2)). Pořadí koeficientů
# vypíše coef().
#
# Nápověda 2:
# Koeficienty modelu získáte funkcí coef() a uložíte je do vektoru. Jeho
# první prvek je β̂₀, druhý β̂₁ a třetí β̂₂. Do vzorce -β̂₁ / (2 × β̂₂)
# dosaďte druhý a třetí prvek vektoru.
#
# Očekávaný výsledek:
# Přímka i logaritmický model nechávají v residuích výrazný oblouk;
# kvadratický model nechává vodorovný pás. AIC: přímka asi 296,6,
# kvadratický model asi 218,3. AIC logaritmického modelu do srovnání
# nepatří, protože má jinou odezvu. Optimum vychází asi 23,7 °C.
#
# Interpretace:
# U ostrovů (U01) pomohl logaritmus, u larev ne. Co rozhoduje o tom,
# jaký tvar vztahu zvolit?

#--------------------------------------------------#
## Opravte zavádějící závěry -----
#--------------------------------------------------#

#----------------------------------------#
### Úloha navíc | L10-N06 -----
#----------------------------------------#

# Zadání:
# Každá z následujících vět zní věrohodně, ale je zavádějící. U každé
# napište do komentáře, co je špatně, a opravte ji. Věta 2 navazuje na
# úlohu navíc N01: svou opravu podložte modelem mod_savci_bez_slona,
# stejnou přímkou jako mod_savci_primka, ale bez slona afrického.
#
# 1. „U tučňáků vrátil Shapiro–Wilkův test p = 0,23. Residua jsou tedy
#    normální a model je v pořádku.“
# 2. „Slon africký má Cookovu vzdálenost 131. Vyřadíme ho z dat a přímka
#    bude v pořádku.“
# 3. „Máme 578 vážení kuřat, proto je interval sklonu 8,3 až 9,3 g za
#    den velmi spolehlivý.“
# 4. „Model sqrt(pocet_endemitu) ~ log(plocha_km2) má AIC asi 95, přímka
#    asi 274. Odmocninový model je proto lepší.“

# Vaše řešení:


# Nápověda 1:
# U každé věty si položte otázku, kterou z pěti kontrol nebo kterou
# zásadu porovnávání modelů věta přehlíží.
#
# Nápověda 2:
# Tabulku bez slona vyberete z data_savci hranatými závorkami
# s podmínkou na sloupec druh (operátor !=). Model z ní zkontrolujte
# stejnými grafy jako v N01. U věty 4 porovnejte odezvy obou modelů.
#
# Očekávaný výsledek:
# 1: Velká p-hodnota neprokazuje normalitu, jen ji test nevyvrátil;
#    o normalitě rozhoduje hlavně Q–Q graf. Navíc je u tučňáků sporná
#    nezávislost (partneři z jednoho hnízda).
# 2: Bez slona afrického se sklon změní asi z 0,97 na 1,73 g na kg
#    a vlivným se stane slon indický (Cookova vzdálenost asi 25);
#    residua zůstávají nenormální. Chyba je ve tvaru modelu, ne ve slonu;
#    pomohl log–log model.
# 3: Kuřat je jen 50 a každé bylo váženo opakovaně, takže pozorování
#    nejsou nezávislá a interval je příliš úzký.
# 4: AIC nelze porovnat mezi modely s různou odezvou (počet endemitů
#    a jeho odmocnina). Odmocninový model obhájíme kontrolami, ne AIC.
#
# Interpretace:
# Která z pěti kontrol byla v těchto větách přehlížena nejčastěji?

#----------------------------------------------------------#
# Ohlédnutí a vlastní kontrola -----
#----------------------------------------------------------#
# Zkuste bez kódu odpovědět na tyto otázky:
# 1. V jakém pořadí jsou kontroly lineárního modelu důležité a proč je
#    normalita residuí na konci?
# 2. Jak v grafu residuí poznáte oblouk a jak vějíř?
# 3. Je šikmý prediktor sám o sobě problém pro lineární model?
# 4. Které úpravy mění jen polohu a měřítko a které i tvar rozdělení?
#    Jak se to projeví na kontrolách?
# 5. Proč nezávislost nepoznáte z grafů a jak ji posoudíte?
# 6. Proč nelze porovnat AIC modelu pro y a modelu pro log(y) nebo
#    sqrt(y)? Co rozhoduje, když kontrolami projde víc kandidátů?
# 7. Co znamená intercept po centrování a co sklon v modelu
#    log(y) ~ log(x)?
# Pokud si nejste jistí, vraťte se k úlohám: otázka 1 k části Pět kontrol,
# otázky 2 a 3 k U01, otázka 4 k U01 a U02, otázka 5 k U02 a U04,
# otázka 6 k U03 a U05 a otázka 7 k U01–U03.
