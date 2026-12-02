# Výuková data L10

Soubor `druhy_galapagy.csv` obsahuje údaje o 30 ostrovech Galapág. Jeden řádek představuje jeden ostrov. Tabulka zahrnuje název ostrova, počet druhů rostlin, počet endemických druhů, plochu ostrova (km²), nejvyšší bod ostrova (m n. m.), vzdálenost k nejbližšímu ostrovu (km), vzdálenost k ostrovu Santa Cruz (km) a plochu sousedního ostrova (km²).

Údaje pocházejí z článku M. P. Johnson a P. H. Raven (1973): Species number and endemism: The Galapagos Archipelago revisited. *Science* 179: 893–895. Tabulka je převzata z datasetu `galamiss` v balíčku [`faraway` 1.0.9](https://cran.r-project.org/package=faraway) (J. Faraway), který je šířen pod licencí GPL. Používáme verzi `galamiss`, která zachovává původní chybějící hodnoty: u šesti ostrovů chybí nejvyšší bod. Verze `gala` ze stejného balíčku tyto hodnoty pro pohodlí doplňuje, a proto ji nepoužíváme.

Reprodukovatelnou přípravu provádí skript `R/prepare_galapagos_data.R`. Skript stáhne připnutý zdrojový balíček z CRAN, ověří jeho otisk SHA-256 a načte z něj tabulku bez instalace balíčku. Názvy ostrovů převede z názvů řádků na čitelný text, převede názvy proměnných do češtiny a počty uloží jako celá čísla. Řádky ani hodnoty nefiltruje a nemění.

SHA-256 souboru `druhy_galapagy.csv`: `a60499f4070e59dfe729035bdb2d14fb84ca6c2db5fee3694ceca1ce84c98fb2`.

Na tato převzatá data se nevztahuje licence původního výukového obsahu v kořenovém `LICENSE.md`; při dalším použití uveďte původní zdroj a balíček `faraway`.

## Stromy z předchozí lekce

Soubor `allometrie_stromu.csv` je nezměněná kopie výukové tabulky z lekce L09 (63 jehličnanů; průměr kmene, výška stromu a druh). V této lekci slouží k připomenutí grafu residuí z předchozí lekce, ke kontrole předpokladů modelů z dřívějších lekcí a k návratu ke stromům na konci lekce. Data pocházejí z datasetu `allometry` v balíčku [`lgrdata` 0.1.1](https://cran.r-project.org/package=lgrdata); měření jsou připisována Johnu Marshallovi z University of Idaho a jsou zveřejněna pod licencí [CC0](https://creativecommons.org/publicdomain/zero/1.0/). Reprodukovatelnou přípravu obsahuje skript `R/prepare_allometry_data.R` v repozitáři L09.

SHA-256 souboru `allometrie_stromu.csv`: `62b9f39eabfe8622a97a8791ee3e5c85c2d0f81c65ea85ca5be3b87a68477043`.

## Modely z dřívějších lekcí

Kapitola „Splňovaly modely z předchozích lekcí předpoklady lineárního modelu?“ znovu odhaduje pět modelů z dřívějších lekcí se stejnými daty a proměnnými jako tehdy. Dvě tabulky jsou nezměněné kopie výukových souborů dřívějších lekcí; zbylá data jsou součástí R.

### Erupce gejzíru Old Faithful (lekce L04)

Soubor `old_faithful_2024.csv` je nezměněná kopie výukové tabulky z lekce L04: 117 erupcí gejzíru Old Faithful z června, července a srpna 2024, jeden řádek na erupci (identifikátor erupce, gejzír, datum, čas, čekání do následující erupce v minutách, záznam webkamerou a délka erupce v sekundách). Pozorování zaznamenali dobrovolníci v databázi [GeyserTimes](https://geysertimes.org/); zdrojem je archiv <https://geysertimes.org/archive/geysers/Old_Faithful_eruptions.tsv.gz>. Postup přípravy (výběr erupcí, výpočet čekání a odstranění tří erupcí) popisuje soubor `data/README.md` v repozitáři L04 a rozbalovací blok „Doplňující: jak vznikl soubor old_faithful_2024.csv“ ve výukových materiálech lekce L04.

Podmínky užití archivu GeyserTimes nebyly ověřeny (stejná výhrada jako v lekci L04). Před dalším veřejným vydáním je ověřte. Převzatá data se neřídí licencí původního výukového textu v kořenovém `LICENSE.md`.

SHA-256 souboru `old_faithful_2024.csv`: `abb9bd02167baba7c75e1679a946900a3438b1a551ca3a4cc5b45f3fd83a2450`.

### Tučňáci z Palmerova souostroví (lekce L06)

Soubor `palmer_penguins.csv` je nezměněná kopie výukové tabulky z lekce L06: všech 344 tučňáků z tabulky `penguins` balíčku [`palmerpenguins` 0.1.1](https://allisonhorst.github.io/palmerpenguins/) s českými názvy osmi proměnných (u dvou tučňáků chybí hmotnost). Data jsou podle dokumentace balíčku dostupná pod licencí CC0; přidruženou studii a citaci uvádí <https://doi.org/10.5281/zenodo.3960218>. Reprodukovatelnou přípravu obsahuje skript `R/prepare_penguin_data.R` v repozitáři L06.

SHA-256 souboru `palmer_penguins.csv`: `051995a0465e8bf9ee339db1775451cbde5966b44bc6a6895fae11a615f60741`.

### Data, která jsou součástí R

- Kosatce (lekce L03): tabulka `iris` z balíčku `datasets`, který je součástí základní instalace R; sloupce `Petal.Width` a `Petal.Length` dostanou stejné české názvy jako v lekci L03.
- Krabi (lekce L08): tabulka `crabs` z balíčku `MASS`, který se instaluje spolu s R; stejně jako v lekci L08 používáme 100 krabů modré formy.
