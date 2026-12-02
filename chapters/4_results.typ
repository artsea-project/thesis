= Ewaluacja (Marta Kociszewska) <chapter-results>

== Metodyka oceny

W celu oceny użyteczności zaimplementowanego systemu oraz weryfikacji wybranych wymagań przeprowadzono badanie z udziałem przedstawicieli grupy docelowej. Zdecydowano się na wykorzystanie metody testowania opartego na scenariuszach (ang. _Scenario-Based Testing_) @scenario-testing, połączonej z metodą głośnego myślenia (ang. _Think-Aloud Protocol_) @user-centered-interface. Połączenie obu technik pozwoliło na weryfikację poprawności realizacji założeń projektowych oraz ocenę rozwiązania z perspektywy osób odpowiadających profilowi zdefiniowanemu w podrozdziale @sec:user-identification.

W ramach badania uczestnicy zostali poproszeni o samodzielne wykonanie zestawu zadań, przy jednoczesnym werbalizowaniu swoich spostrzeżeń, oczekiwań oraz napotkanych trudności. Moderator badania nie ingerował w przebieg zadań, ograniczając się do rejestrowania czasu realizacji, liczby błędów, zawahań oraz komentarzy badanych.

Przed przystąpieniem do testu każdy uczestnik otrzymał dostęp do środowiska testowego aplikacji oraz przygotowaną instrukcję obsługi systemu. Miało to na celu odwzorowanie rzeczywistego procesu wdrożenia nowego artysty oraz weryfikację, czy dostarczona instrukcja spełnia swoją funkcję i wspiera samodzielną konfigurację.

Scenariusz testowy zaprojektowano tak, aby obejmował pełny cykl tworzenia portfolio. Zadania wraz z odpowiadającymi im przypadkami użycia zdefiniowanymi w podrozdziale @sec:use-cases przedstawiono w tabeli (@tab:test-scenario).

#figure(
  caption: [Scenariusz testowy ewaluacji systemu],
  kind: table,
  table(
    columns: (1fr, 2fr, 1fr, 2fr),
    table.header([*Krok*], [*Treść zadania*], [*Powiązany przypadek użycia*], [*Kryterium sukcesu*]),
    [1], [Zarejestruj się w systemie], [PU4 @tab:pu4], [Poprawna rejestracja konta i udane logowanie],
    [2], [Uzupełnij profil artysty (zdjęcie, dane podstawowe, biografia, linki społecznościowe)], [PU13 @tab:pu13], [Poprawne wgranie zdjęcia, uzupełnienie co najmniej dwóch sekcji biografii oraz dodanie min. jednego linku społecznościowego],
    [3], [Dodaj co najmniej trzy prace, załączając do nich pliki multimedialne oraz opisy], [PU5 @tab:pu5, PU7 @tab:pu7, PU9 @tab:pu9, PU11 @tab:pu11], [Utworzenie i zapisanie co najmniej 3 prac z tytułem, przypisaną kategorią i tagami oraz plikami, poprawne wybranie okładki. Weryfikacja założenia z profilu persony (Kontekst użycia systemu, @tab:persona-artist-details) - czas dodania pojedynczej pracy poniżej 3 minut],
    [4], [Zmodyfikuj wygląd portfolio, używając dostępnych opcji personalizacji], [PU14 @tab:pu14], [Modyfikacja układu siatki Bento Box oraz zmiana kolorystyki i czcionek (ręcznie lub poprzez gotowy motyw)],
    [5], [Zapisz zmiany i sprawdź wygląd portfolio], [PU1 @tab:pu1, PU2 @tab:pu2, PU3 @tab:pu3], [Zapisanie konfiguracji oraz sprawdzenie, czy wprowadzone zmiany są widoczne na stronie publicznej]

  ),
) <tab:test-scenario>

Pełną treść instrukcji sesji oraz scenariusza przekazanego uczestnikom badania zamieszczono w załączniku @appendix:a. W załączniku @appendix:b umieszczono dostarczoną uczestnikom instrukcję obsługi systemu.

== Przebieg i wyniki badania

Badanie użyteczności przeprowadzono w grupie liczącej 5 uczestników, odpowiadających profilowi docelowego użytkownika - osób zajmujących się twórczością artystyczną, nieposiadających zaawansowanej wiedzy technicznej. Sesje odbywały się indywidualnie i trwały średnio 36 minut. 

W trakcie realizacji badania rejestrowano czas wykonywania poszczególnych kroków oraz komentarze werbalizowane w ramach protokołu głośnego myślenia. Zestawienie obserwacji przedstawiono w tabeli (@tab:test-results).

#figure(
  caption: [Zestawienie wyników ewaluacji dla poszczególnych kroków scenariusza],
  kind: table,
  table(
    columns: (0.3fr, 0.5fr, 2fr),
    align: left,
    table.header([*Krok*], [*Średni czas [min:s]*], [*Werbalizowane obserwacje*]),
  [1],[1:46],[ - Czy są jakieś wymagania do hasła? Bo nic nie jest napisane],
  [2],[10:04],
  [ - Szczerze, nie widzę powodu, żeby pisać coś pod "Skontaktuj się ze mną" \
  - Myślałam, że login a ta nazwa wyświetlana to będzie coś innego. A mogą być różne? \
  - Za dużo tego tekstu o mnie, nie chce mi się tyle rozpisywać \
  - Chciałabym dodać kilka swoich zdjęć \
  ],
  [3],[10:18],[ - Nie mam pomysłu, jakie dać tagi \
  - Nie ma żadnej kategorii? Jak mogę ją dodać, jak wyjdę, to się nie usunie? Dobra, wychodzę. I co, usunie mi się? \
  - A są już jakieś kategorie? A dobra, tu dodaje. I co, nie dodało się? Nie no, niby duplikat. Dobra, bo to dalej wyszukuje \
  - Każde muszę przeklikiwać na angielski? Fajnie by było, jakby był jeden przycisk, żeby zamieniać wszystkie],
  [4],[9:09],[ - Szkoda, że nie mogę dodać kilku prac na raz \
  - Skomplikowany ten Bento, ja bym od razu chciał mieć jakiś gotowy \
  - O, tu spoko, że jest podgląd, bo wcześniej nie było],
  [5],[4:56],[ - Fajnie, bardzo ładnie to wygląda \ 
  - Chyba spoko, ale ten motyw zielony mało widać różnicy],
  )
)<tab:test-results>

== Analiza obserwacji 

Wszyscy uczestnicy przeszli pełny proces konfiguracji portfolio bez pomocy moderatora. Wyniki wskazują, że aplikacja odpowiada na główne potrzeby artysty (@tab:persona-artist, @tab:persona-artist-details), z wyjątkiem założonego limitu czasu dodawania pracy, który omówiono poniżej. Badanie objęło wybrane wymagania funkcjonalne (@sec:functional-requirements). Nie weryfikowano w nim technicznych wymagań jakościowych (@sec:quality-requirements), takich jak bezpieczeństwo czy wydajność.

Analiza średnich czasów wykonania poszczególnych kroków wykazała, że proces rejestracji konta przebiega sprawnie i nie stanowi bariery wejścia. W kroku trzecim żaden z uczestników nie zdecydował się dodać więcej niż wymagane minimum trzech prac, a średni czas dodania trzech prac wyniósł 10 minut i 18 sekund, przekładając się na ok. 3 minuty i 30 sekund na pojedynczą pracę. Wynik jest zbliżony do docelowego progu 3 minut. Należy zaznaczyć, że zmierzony czas obejmował zapoznanie się z formularzem. Dodanie pierwszej pracy zajęło użytkownikom więcej czasu, jednak po opanowaniu interfejsu czas dodawania kolejnych prac zauważalnie się zmniejszył. Wydłużony czas realizacji kroku drugiego wynikał głównie z redagowania opisów biograficznych, nie z trudności technicznych. Z tego powodu nie uznano tego czasu za błędny. 

Werbalizowane podczas badania komentarze nie ujawniły błędów krytycznych blokujących realizację założonych celów. Zgłoszone uwagi i wątpliwości dotyczyły następujących obszarów:
+ Rejestracja konta: w formularzu rejestracyjnym brakowało jawnej listy wymagań dotyczących hasła, 
+ Obsługa wielojęzyczności: zwrócono uwagę na brak możliwości globalnego przełączenia wersji językowej, wymuszający osobne przełączenie każdego pola formularza,
+ Konfiguracja układu Bento Box: brakowało gotowych układów oraz możliwości dodania kilku prac do siatki jednocześnie,
+ Gotowe motywy: wskazano, że po wybraniu motywu "Jasny-zielony" różnica w wyglądzie była mało widoczna, 
+ Profil artysty: zwrócono uwagę na dużą ilość tekstu do uzupełnienia oraz brak możliwości dodania kilku zdjęć,
+ Kategorie i tagi: pojawiły się wątpliwości dotyczące doboru tagów, dodawania kategorii oraz możliwej utraty danych po wyjściu z formularza.

Część zgłaszanych wątpliwości została już szczegółowo wyjaśniona w przekazanej instrukcji obsługi (@appendix:b). Wskazuje ona, że nazwa podawana podczas rejestracji jest wyświetlana na stronie z możliwością późniejszej zmiany, wymienia opcjonalność pól oraz wyjaśnia możliwość dodawania nowej kategorii bezpośrednio z poziomu formularza pracy. W związku z tym nie stwierdzono potrzeby modyfikacji systemu, czy też samej instrukcji - zaobserwowane wahania wynikały z faktu, że badani w pierwszej kolejności eksplorowali interfejs intuicyjnie, bez sięgania do dokumentacji.

Ewaluacja potwierdziła poprawność przyjętych założeń projektowych i wysoką użyteczność aplikacji dla użytkowników nietechnicznych. Zidentyfikowane braki nie wpływają na stabilność ani realizację przypadków użycia, jednak stanowią bazę do zaplanowania dalszego rozwoju systemu.

== Testy automatyczne

Uzupełnieniem badania użyteczności była automatyczna weryfikacja poprawności działania systemu za pomocą testów jednostkowych, integracyjnych oraz testów End-to-End (E2E). Pozwoliły one zweryfikować wybrane wymagania funkcjonalne (@sec:functional-requirements) i jakościowe (@sec:quality-requirements), w tym mechanizmy bezpieczeństwa, walidacji i spójności danych, których nie obejmował scenariusz testowy. 

=== Testy End-to-End (E2E)

Testy E2E weryfikowały pełne ścieżki interakcji zarówno po stronie publicznej, jak i w prywatnym panelu administracyjnym. 

==== Część publiczna i wielojęzyczność

W ramach weryfikacji części publicznej potwierdzono poprawność domyślnego wybierania wersji polskiej wraz z automatycznym wykrywaniem języka przeglądarki i przekierowaniem do wersji angielskiej oraz manualnego przełączania wersji językowej z zapamiętaniem wyboru. Dodatkowo sprawdzono tłumaczenie metadanych strony oraz przejście ze stopki do ekranu logowania panelu.

==== Uwierzytelnianie i ochrona panelu artysty

Scenariusze dotyczyły pełnego procesu rejestracji przy pierwszym logowaniu za pomocą jednorazowego tokenu, wraz z walidacją zgodności haseł oraz blokadą ponownego użycia linku. Zweryfikowano też mechanizm logowania i wylogowania, ochronę podstron panelu przed dostępem bez aktywnej sesji, przekierowanie do ekranu logowania po wylogowaniu w innej karcie, reakcję na usunięcie sesji z bazy danych, blokadę logowania po trzydziestu błędnych próbach podania hasła oraz brak ujawniania wewnętrznych adresów API uwierzytelniania.

=== Testy jednostkowe i integracyjne

Testy jednostkowe i integracyjne skoncentrowano na weryfikacji logiki biznesowej oraz warstwy danych. W ramach testowania bazy danych sprawdzano poprawność schematu, relacji między tabelami, kaskadowego usuwania oraz mechanizmów inicjalizacji danych. Kolejnym testowanym obszarem było zarządzanie treścią i walidacja. Testy obejmowały operacje zapisu odpowiedzialne za tworzenie, edycję i usuwanie prac, kategorii i tagów, a także walidację danych wejściowych i reguł obsługi multimediów, tj. widoczności, limitu rozmiaru i dozwolonych formatów. W profilu artysty weryfikowano walidację danych, odczyt treści oraz udostępnianie zdjęcia profilowego. Sprawdzano również walidację oraz normalizację układu Bento Box, wykrywanie kolizji i błędnych rozmiarów kafelków, spójność układu desktop i mobile, odczyt wymiarów okładek na potrzeby układu _masonry_ oraz obsługę motywów i palety kolorów. Istotną część zestawu stanowiły testy dotyczące bezpieczeństwa, w tym mechanizmów ograniczania liczby prób logowania, generowania tokenów instalacyjnych oraz procedury resetowania hasła.

Zestawienie obszarów objętych testami automatycznymi
przedstawiono poniżej (@tab:automated-tests).

#figure(
  caption: [Zakres testów automatycznych w
  systemie],
  kind: table,
  table(
    columns: (1fr, 2.2fr),
    align: left,
    table.header([*Typ testów*], [*Główne
    weryfikowane obszary*]),
    [Testy E2E (część publiczna)],
    [Routing wielojęzyczny (PL/EN), zapamiętywanie języka,
    metadane, przejście do ekranu logowania],
    [Testy E2E (uwierzytelnianie)],
    [Rejestracja z jednorazowym tokenem, logowanie i
    wylogowanie, ochrona podstron panelu, obsługa sesji i blokada logowania],
    [Testy jednostkowe i integracyjne],
    [Relacje w bazie danych, operacje zapisu (prace,
    kategorie, tagi), walidacja mediów, walidacja profilu,
    walidacja układu Bento Box i motywów, mechanizmy
    bezpieczeństwa],
  ),
) <tab:automated-tests>

Wszystkie zaimplementowane zestawy testów zakończyły się wynikiem pozytywnym w ramach automatycznej weryfikacji w potoku CI, potwierdzając poprawność działania logiki serwerowej, spójność danych w bazie oraz realizację przyjętych wymagań bezpieczeństwa i wielojęzyczności.

