# Analiza sprzedaży i jakości danych — Adventure Works Cycles

Projekt analityczny zrealizowany w ramach kursu **Analityk Danych & AI (Future Collars)** na bazie danych **AdventureWorks** (SQL Server / Azure SQL) oraz raportu sprzedażowego w **Power BI**[cite: 11, 12, 14]. Analiza obejmuje wstępne rozpoznanie danych w SQL, budowę raportu sprzedażowego oraz audyt jakości danych pod kątem rzetelności wniosków biznesowych[cite: 11, 14, 15, 17].

## 🛠️ Wykorzystane narzędzia i techniki
* **SQL:** zapytania agregujące, łączenia tabel (`JOIN`, w tym `LEFT JOIN` przy wykrywaniu braków danych), filtrowanie (`WHERE ... IS NULL`, `DISTINCT`), sortowanie i analiza relacji między tabelami[cite: 13, 17, 19]
* **Power BI:** modelowanie danych, miary i logika biznesowa (DAX), raportowanie i wizualizacja sprzedaży[cite: 11, 15, 16]
* **Kontrola jakości danych (Data Quality):** identyfikacja braków powiązań, anomalii i ryzyk biznesowych w danych źródłowych

## 📂 Pliki w repozytorium
* `clients.sql` – zapytanie sprawdzające bazę klientów[cite: 14, 21]
* `product_category.sql` – zestawienie kategorii produktów występujących w sprzedaży[cite: 14, 21]
* `top_1.sql` – identyfikacja największego zamówienia pod względem wartości[cite: 14, 21]
* `products_without_subcategory.sql` – wyszukanie produktów bez przypisanej podkategorii (`LEFT JOIN` / `IS NULL`) oraz ocena wpływu na hierarchię asortymentu[cite: 11, 17, 19, 21]
* `sales_without_sales_order.sql` – weryfikacja brakujących powiązań / zamówień bez przypisanego sprzedawcy i ocena ich wpływu na rozliczenia oraz raportowanie[cite: 11, 17, 19, 21]

## 📊 Najważniejsze wnioski z analizy
* **Struktura sprzedaży według regionów:** łączna sprzedaż wyniosła **$123,22 mln**, z czego dominującą część wygenerowała Ameryka Północna (**$89,23 mln**), natomiast od lipca 2013 r. wyraźnie rośnie udział Europy (**$22,17 mln**) oraz regionu Pacyfiku (**$11,81 mln**), które wcześniej miały śladowy udział[cite: 11].
* **Dynamika dzienna:** na wykresie dziennym widoczne są wyraźne piki sprzedażowe w konkretnych dniach, co sugeruje większe zamówienia B2B lub cykliczne rozliczenia[cite: 11].
* **Asortyment:** najwyższą sprzedaż ilościową notują podstawowe akcesoria i odzież (m.in. bidony, czapki, kaski), a w kategorii *Accessories* wyróżniają się kaski — na czele z *Sport-100 Helmet* w różnych wariantach kolorystycznych[cite: 11].
* **Czas realizacji i powody zakupu:** średni czas realizacji zamówienia to **7 dni** we wszystkich regionach, a wśród powodów sprzedaży (*SalesReason*) dominuje kategoria *Other* (duży odsetek zamówień bez przypisanego konkretnego powodu)[cite: 11].

## 🔍 Jakość danych i rekomendacje
Raport dobrze oddaje ogólny obraz sprzedaży, jednak przy analizach szczegółowych należy uwzględnić dwie główne nieścisłości w danych[cite: 11]:
1. **Brak przypisanego sprzedawcy w części zamówień** – może zaburzać ocenę wyników handlowców oraz stwarzać ryzyko błędów przy rozliczaniu prowizji i premii rocznych. Rekomendacja: weryfikacja i uzupełnienie braków w systemie źródłowym[cite: 11].
2. **Produkty bez przypisanej podkategorii** – część pozycji wypada z analizy hierarchii lub filtrowania po podkategorii. Rekomendacja: uzupełnienie brakujących przypisań w słowniku/tabeli produktów[cite: 11, 17].

## 🔗 Raport Power BI
Pełny raport w formacie `.pbix` udostępniony w chmurze (OneDrive): [Otwórz raport Power BI](https://1drv.ms/f/c/6af9734c9514986c/IgAZpR9jTBEGSoBww0EeoGnYAQnmMLrsoQZHtk_p8Hw0PXc?e=cOmXig)[cite: 11, 18].
