= Ewaluacja (Marta Kociszewska) <chapter-results>

== Metodyka oceny

W celu weryfikacji zaimplementowanego systemu pod kątem spełnienia wymagań funkcjonalnych i niefunkcjonalnych przeprowadzono badanie z udziałem przedstawicieli grupy docelowej. Zdecydowano się na wykorzystanie metody testowania opartego na scenariuszach (ang. _Scenario-Based Testing_) @scenario-testing, połączonej z metodą głośnego myślenia (ang. _Think-Aloud Protocol_) @user-centered-interface. Połączenie obu technik pozwoliło na weryfikację poprawności realizacji założeń projektowych oraz ocenę rozwiązania z perspektywy osób odpowiadających profilowi zdefiniowanemu w podrozdziale @sec:user-identification.

W ramach badania uczestnicy zostali poproszeni o samodzielne wykonanie zestawu zadań, przy jednoczesnym werbalizowaniu swoich spostrzeżeń, oczekiwań oraz napotkanych trudności. Moderator badania nie ingerował w przebieg zadań, ograniczając się do rejestrowania czasu realizacji, liczby błędów, zawahań oraz komentarzy badanych.

Przed przystąpieniem do testu każdy uczestnik otrzymał dostęp do środowiska testowego aplikacji oraz przygotowaną instrukcję obsługi systemu. Miało to na celu odwzorowanie rzeczywistego procesu wdrożenia nowego artysty oraz weryfikację, czy dostarczona instrukcja spełnia swoją funkcję i wspiera samodzielną konfigurację.

Scenariusz testowy zaprojektowano tak, aby obejmował pełny cykl tworzenia portfolio. Zadania wraz z odpowiadającymi im przypadkami użycia zdefiniowanymi w podrozdziale @sec:use-cases przedstawiono w poniższej tabeli.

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

W trakcie realizacji badania rejestrowano czas wykonywania poszczególnych kroków oraz komentarze werbalizowane w ramach protokołu głośnego myślenia. Zestawienie obserwacji przedstawiono w poniższej tabeli.

#figure(
  caption: [Zestawienie wyników ewaluacji dla poszczególnych kroków scenariusza],
  kind: table,
  table(
    columns: (0.3fr, 0.7fr, 2fr),
    table.header([*Krok*], [*Średni czas [min.]*], [*Werbalizowane obserwacje*]),
  [1],[1:46],[Czy są jakieś wymagania do hasła? Bo nic nie jest napisane],
  [2],[10:04],
  [Szczerze, nie widzę powodu, żeby pisać coś pod "Skontaktuj się ze mną" \
  Myślałam, że login a ta nazwa wyświetlana to będzie coś innego. A mogą być różne? \
  Za dużo tego tekstu o mnie, nie chce mi się się tyle rozpisywać \
  Chciałabym dodać kilka swoich zdjęć \
  ],
  [3],[10:18],[Nie mam pomysłu jakie dać tagi \
  Nie ma żadnej kategorii? Jak mogę ją dodać, jak wyjdę to się nie usunie? Dobra, wychodzę. I co usunie mi się? \
  A są już jakieś kategorie? A dobra, tu dodaje. I co nie dodało się? Nie no niby duplikat. Dobra bo to dalej wyszukuje \
  Każde muszę przeklikiwać na angielski? Fajnie by było jakby był jeden przycisk, żeby zamieniać wszystkie],
  [4],[9:09],[Szkoda, że nie mogę dodać kilku prac na raz \
  Skomplikowany ten Bento, ja bym od razu chciał mieć jakiś gotowy \
  O, tu spoko, że jest podgląd bo wcześniej nie było ],
  [5],[4:56],[Fajnie, bardzo ładnie to wygląda \ 
  Chyba spoko, ale ten motyw zielony mało widać różnicy],
  )
)<tab:test-results>

== Analiza obserwacji 

Przeprowadzone badanie użyteczności, że zaimplementowany system spełnia założone wymagania funkcjnalne (@sec:functional-requirements) oraz jakościowe (@sec:quality-requirements). Potwierdziło ono również, że aplikacja odpowiada na potrzeby grupy docelowej zdefiniowanej w profilu artysty (@tab:persona-artist, @tab:persona-artist-details). Wszyscy uczestnicy, bez większy trudności, przeszli przez pełny proces konfiguracji portfolio.

Analiza średnich czasów wykonania poszczególnych kroków, wykazała, że proces rejestracji konta przebiega sprawnie i nie stanowi bariery wejścia. W kroku trzecim średni czas dodania trzech prac wyniósł 10 minut i 18 sekund, przekładając się na ok. 3 minuty i 30 sekund na pojedynczą pracę. Wynik jest zbliżony do docelowego progu 3 minut. Należy zaznaczyć, że zmierzony czas obejmował zapoznanie się z formularzem. Dodanie pierwszej pracy, zajeło użytkownikom więcej czasu, jednak po opanowaniu interfejsu czas dodawania kolejny prac zauważalnie się zmniejszył. Wydłużony czas relizacji kroku 2 wynikał głównie z redagowania opisów biograficznych, nie z trudności technicznych. Z tego powodu, nie uznano tego czas za błędny. 

Werbalizowane podczas badania komentarze nie ujawniły błędów krytycznych blokujących realizację załozonych celów. Zgłoszone uwagi miały charakter optymalizacyjny. Obejmowały m.in:
+ Rejestracja konta: w formularzu rejestracyjnym brakowało jawnej listy wymagań dotyczących hasła, 
+ Obsługa wielojęzczyności: zwrócono uwagę na brak możliwości globalnego przełączenia wersji językowej, wymaszający osobne przełączenie każdego pola formularza,
+ Konfiguracja układu Bento Box: brakowało gotowych, wstępnie skonfigurowanych szablonów oraz funkcji dodawania kliku prac do siatki jednocześnie
+ Gotowe motywy: wskazano na niewystarczające zróżnicowanie wizualne gotowych motywów (w szczególności motywu "Jasny (zieleń)"

Część zgłaszanych wątpliwości została już szczegółówo wyjaśniona w przekazanej instrukcji  obsługi (@appendix:b). Wskazuje ona, że nazwa podawana podczas rejestracji jest wyświetlana na stronie z możliwością późniejszej zmiany, wymienia opcjonalność pól oraz wyjaśnia możliwość dodawania nowej kateorii bezpośrednio z poziomu formularza pracy. W związku z tym nie stwierdzono potrzeby modyfikacji systemu, czy też samej instrukcji - zaobserwowane wahania wynikały z faktu, że badani w pierwszej kolejności eksprolowali interfejs intuicyjnie, bez sięgania do dokumentacji.

Ewaluacja potwierdziła poprawność przyjętych założeń projektowych i wysoką użyteczność apliakcji dla użytkowników nietechnicznych. Zidentyfikowane braki nie wpływaja na stabliność ani realizację przypadków użycia, jednak stanowią bazę do zaplanowania dalszego rozwoju systemu.