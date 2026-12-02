= Streszczenie

Artyści coraz częściej wybierają internet do prezentowania swoich prac, jednak osobom o niewielkiej wiedzy technicznej trudno jest samodzielnie stworzyć własną stronę internetową. Zatrudnienie programisty jest związane z wysokimi kosztami, a kreatory dostępne online nie są przystosowane specjalnie do tworzenia portfolio i tylko częściowo odpowiadają potrzebom artysty. Wykorzystanie takiego kreatora wiąże również artystę z infrastrukturą danej platformy, a konfiguracja z jego pomocą potrafi być bardzo czasochłonna.

Celem pracy było zaprojektowanie oraz zaimplementowanie systemu do zarządzania treścią przeznaczonego dla pojedynczego artysty. Zakres obejmował analizę wymagań, projekt interfejsu, implementację aplikacji oraz jej ewaluację. Powstała aplikacja ArtSea składa się ze strony publicznej dostępnej w dwóch językach, polskim i angielskim, oraz panelu artysty. Panel służy do manipulowania treścią wyświetlaną na publicznym portfolio: dodawania prac, przypisywania im kategorii i tagów, uzupełniania informacji na temat swojej osoby oraz zmiany wyglądu strony przez wybór czcionek i kolorów oraz ułożenie prac na głównej stronie w siatce Bento. Aplikacja może zostać uruchomiona na wybranym przez artystę serwerze.

Projekt został zrealizowany w modelu hybrydowym. Na początku powstały wymagania, model danych oraz makiety, a implementacja postępowała przyrostowo. System zbudowano z wykorzystaniem języka TypeScript, platformy Next.js i bazy danych PostgreSQL. Poprawność działania aplikacji sprawdzono z użyciem testów jednostkowych, integracyjnych i testów E2E uruchamianych w potoku CI. Użyteczność oceniono w badaniu z udziałem grupy docelowej, na którą składało się pięć osób, które wykonywały zadania ze scenariusza testowego, komentując na głos swoje działania i wątpliwości.

Wszyscy uczestnicy badania samodzielnie skonfigurowali portfolio, a dodanie jednej pracy zajęło im średnio około 3,5 minuty. Wszystkie testy automatyczne zakończyły się pozytywnie. Wyniki badań potwierdzają, że opracowany system pozwala osobie nietechnicznej samodzielnie opublikować swoje portfolio. Uwagi zebrane podczas badania wskazują obszary wymagające dalszego rozwoju, jak np. wprowadzenie gotowych układów Bento czy hurtowe dodawanie prac.

== Słowa kluczowe:
portfolio artysty, system zarządzania treścią, aplikacja internetowa, Next.js, PostgreSQL, badanie użyteczności

== Dziedzina nauki i techniki, zgodnie z wymogami OECD:
nauki inżynieryjne i techniczne; elektrotechnika, elektronika, inżynieria informatyczna
