= Hosting (Benjamin Jurewicz) <chapter-hosting>

Rozdział opisuje wdrożenie aplikacji ArtSea, czyli uruchomienie jej kontenerów na wybranej infrastrukturze i udostępnienie portfolio pod domeną artysty. Wdrożenie składa się z kontenerów Dockera uruchamianych przez Docker Compose, a cały stan portfolio przechowuje kontener bazy danych PostgreSQL z dołączonym wolumenem, zgodnie z architekturą opisaną w rozdziale @chapter-tech-stack.

Rozdział najpierw opisuje przebieg wdrożenia, który automatyzuje dołączony do aplikacji skrypt instalacyjny. Następnie przedstawia kryteria wyboru miejsca wdrożenia i porównuje według nich pięć wariantów. Są to hosting współdzielony, budżetowy serwer VPS (ang. virtual private server), standardowy serwer VPS, platforma PaaS (ang. platform as a service) oraz komputer lokalny. Na końcu rozdział przedstawia zestawienie kosztów, łącznie z zakupem domeny.

== Wdrożenie aplikacji <sec-hosting-deployment>

W trybie domyślnym wdrożenie obejmuje trzy kontenery uruchamiane przez Docker Compose z plików dołączonych do repozytorium aplikacji. Kontener aplikacji jest bezstanowy i nie ma dołączonego wolumenu. Nasłuchuje wyłącznie na lokalnym interfejsie serwera, więc nie jest bezpośrednio dostępny z internetu. Kontener PostgreSQL przechowuje w dołączonym wolumenie cały stan portfolio, łącznie ze zdjęciami prac. Trzeci kontener zawiera serwer Caddy, który pełni rolę odwrotnego proxy opisaną w @sec-caddy. Nasłuchuje on na portach 80 i 443, a jego wolumeny przechowują certyfikaty i konfigurację. Schemat uruchomionej aplikacji przedstawia rysunek @fig-architektura.

Tryb zewnętrznego proxy jest przeznaczony dla osób utrzymujących już własne odwrotne proxy. W tym trybie skrypt uruchamia tylko kontenery aplikacji i bazy danych. HTTPS jest obsługiwane przez istniejące odwrotne proxy zamiast przez Caddy.

Cały przebieg wdrożenia automatyzuje skrypt instalacyjny dołączony do aplikacji. Po zalogowaniu na serwer wdrożenie uruchamia się jednym poleceniem:

```sh
curl -fsSL https://raw.githubusercontent.com/artsea-project/artsea-webapp/main/scripts/install.sh | sh
```

Skrypt pobiera aplikację bezpośrednio z repozytorium GitHub, a jeśli Dockera nie ma, instaluje go za pomocą oficjalnego instalatora. Następnie generuje silne hasło bazy danych i zapisuje je razem z publicznym adresem witryny, nazwą projektu Compose oraz trybem proxy w prywatnym pliku konfiguracyjnym `.env.deploy`. Skrypt uruchamia kontenery i czeka, aż kontrole stanu (ang. health checks) potwierdzą ich poprawne działanie. W trybie domyślnym zapisuje także konfigurację Caddy dla podanej domeny i sprawdza, czy witryna jest dostępna przez HTTPS z zaufanym certyfikatem.

Przed uruchomieniem skryptu muszą być spełnione następujące warunki. Serwer musi działać pod kontrolą systemu Linux. Zapora serwera musi przepuszczać ruch na portach 80 i 443. Rekord DNS domeny musi wskazywać adres IP serwera.

Po uruchomieniu skrypt wyświetla prywatny link z tokenem, który pozwala utworzyć konto artysty. Konto zakłada się jednorazowo. Od tego momentu cała obsługa portfolio przebiega w panelu artysty i nie wymaga korzystania z terminala.

Aktualizacja aplikacji przebiega według tego samego schematu. Artysta pobiera nową wersję kodu i ponownie uruchamia skrypt. Skrypt wymienia kontener aplikacji, a przy każdym starcie aplikacja wykonuje migracje schematu bazy narzędziami Drizzle ORM.

Zmiana domeny polega na skierowaniu nowej domeny na ten sam serwer, poprawieniu adresu w pliku konfiguracyjnym i ponownym uruchomieniu skryptu. Skrypt sprawdza najpierw, czy nowa domena działa przez HTTPS. W razie niepowodzenia przywraca poprzednią konfigurację, więc artysta nie traci działającej witryny. Treść portfolio i konto artysty pozostają niezmienione.

Wdrożenie wymaga niewielkich zasobów. Kontenery mieszczą się w około dwóch gigabajtach pamięci RAM, a objętość dysku zależy głównie od liczby zdjęć w bazie danych.

== Kryteria wyboru miejsca wdrożenia <sec-hosting-criteria>

Kryteria wynikają z architektury wdrożenia opisanej w poprzednim podrozdziale oraz z profilu odbiorcy ustalonego w rozdziale @chapter-existing-solutions, czyli artysty bez doświadczenia w programowaniu, który chce ograniczać koszty w długim okresie.

Do wdrożenia aplikacji potrzebne jest środowisko, które pozwala uruchomić kontenery Dockera i Docker Compose na serwerze z systemem Linux, dysponuje wystarczającą pamięcią RAM i dyskiem, przechowuje dane trwale między restartami oraz udostępnia porty 80 i 443. Witryna portfolio ma działać bez przerw, więc dostępność miejsca wdrożenia nie może zależeć od usypiania usługi ani od włączenia komputera przez artystę. Portfolio ma działać pod własną domeną artysty, a limit kosztów ma być znany z góry, bez rozliczeń zależnych od ruchu. Artysta potrzebuje przy tym wdrożenia o możliwie małym nakładzie pracy oraz łatwego przeniesienia portfolio do innego dostawcy.

W następnym podrozdziale porównano wybrane warianty według tych kryteriów.

== Porównanie dostawców <sec-hosting-providers>

Wybrane warianty reprezentują różne modele udostępniania infrastruktury. Hosting współdzielony nie daje żadnej kontroli nad środowiskiem. Mikrus jest przykładem budżetowego serwera VPS rozliczanego rocznie, Hetzner standardowego serwera VPS rozliczanego miesięcznie, Render platformy PaaS zarządzającej wdrożeniem bez dostępu do serwera, a komputer lokalny hostingu we własnym zakresie.

=== Hosting współdzielony

W ramach hostingu współdzielonego klienci dostawcy korzystają z tego samego serwera. Przykładem jest oferta nazwa.pl, która udostępnia środowisko do uruchamiania aplikacji napisanych w PHP, dostęp przez SSH oraz panel administracyjny @nazwa-hosting. Użytkownik nie ma dostępu do pełnego systemu i nie uruchamia własnych procesów systemowych.

Wdrożenie ArtSea na takim hostingu jest niemożliwe. Aplikacja wymaga uruchomienia własnych kontenerów Dockera, na co typowe pakiety hostingów współdzielonych nie pozwalają. Wariant jest jednak objęty porównaniem, ponieważ niska cena czyni go opcją, na którą mogą trafić osoby bez wiedzy technicznej.

=== Mikrus

Mikrus oferuje budżetowe serwery VPS rozliczane rocznie, kierowane do nauki i projektów hobbystycznych @mikrus-offer. Serwery pracują w Finlandii. Najtańszy plan ze wsparciem Dockera, oznaczony 2.1, kosztuje 75 zł rocznie i oferuje 1 GB pamięci RAM. Plan 3.0 kosztuje 130 zł rocznie i oferuje 2 GB pamięci RAM oraz 25 GB dysku. Ceny są ostateczne i nie zmieniają się przy przedłużeniu usługi @mikrus-offer.

Żaden plan nie otrzymuje własnego publicznego adresu IPv4, a porty 80 i 443 pozostają pod kontrolą dostawcy. Witryny wystawia się przez przekierowane porty o wysokich numerach oraz bezpłatne subdomeny dostawcy z automatycznym HTTPS @mikrus-ports @mikrus-subdomains.

Wdrożenie ArtSea wymaga więc trybu zewnętrznego proxy oraz konfiguracji wykonanej poza skryptem instalacyjnym. Podpięcie własnej domeny także wykracza poza standardowe narzędzia dostawcy.

Mikrus jest najtańszym wariantem, w którym wdrożenie da się uruchomić. Roczny koszt planu 3.0 odpowiada około jednej trzeciej rocznego kosztu Hetznera. Wadą pozostaje uzależnienie wystawienia witryny od usług dostawcy.

=== Hetzner

Hetzner oferuje wynajem wirtualnych serwerów w chmurze @hetzner-prices. Przykładowy plan CX23 z serii kosztowo zoptymalizowanej obejmuje dwa współdzielone rdzenie, 4 GB pamięci RAM i 40 GB dysku NVMe. Cena wynosi 5,99 euro miesięcznie bez podatku VAT @hetzner-prices, do czego dochodzi opłata za publiczny adres IPv4. Serwery dostępne są między innymi w Niemczech i w Finlandii, a plan zawiera 20 TB ruchu miesięcznie. Plany kosztowo zoptymalizowane bywają okresowo niedostępne w ofercie @hetzner-prices.

Roczny koszt serwera z adresem IPv4 wynosi około 96 euro brutto, czyli około 425 zł przy średnim kursie euro z 3 grudnia 2026 roku @nbp-eur. Serwer działa pod kontrolą systemu Linux z pełnym dostępem administratora. Dostawca udostępnia ponadto gotowy obraz serwera z zainstalowanym Dockerem i Docker Compose, wybierany przy tworzeniu serwera @hetzner-docker-ce. Wdrożenie polega wówczas na wykonaniu jednego polecenia instalacyjnego i obejmuje cały przebieg opisany wcześniej, bez etapu instalacji Dockera.

Dostawca rozlicza serwer po stawce godzinowej, a miesięczna cena stanowi górny limit opłaty, więc przy krótszym okresie użycia płaci się wyłącznie za przepracowane godziny @hetzner-prices. Pozwala to uruchomić serwer testowo i usunąć go po sprawdzeniu wdrożenia.

=== Render

Render jest platformą PaaS, która buduje i uruchamia aplikację z repozytorium Git bez dostępu do serwera @render-pricing. Platforma obsługuje kontenery Dockera i wdraża aplikację automatycznie po wypchnięciu zmian do repozytorium.

Wdrożenie aplikacji nie odpowiada jednak modelowi platformy. Render nie uruchamia plików Docker Compose, więc wdrożenie opisane w tej pracy nie przenosi się na platformę bezpośrednio. Każdą usługę konfiguruje się osobno w panelu platformy. Ponadto aplikacja korzysta z bazy danych, którą sama uruchamia w swoim wdrożeniu, i nie przewiduje podłączania zewnętrznej bazy danych, więc usługa zarządzanej bazy PostgreSQL oferowana przez platformę nie może zastąpić kontenera bazy z wdrożenia.

Wdrożenie zbudowane od nowa w modelu platformy napotyka dodatkowe ograniczenia. Wariant bezpłatny usługi sieciowej usypia aplikację po 15 minutach bezczynności, a pierwsze wejście na stronę wywołuje wtedy kilkudziesięciosekundowe opóźnienie @render-docs-free. Wariant bezpłatny bazy danych wygasa 30 dni po utworzeniu i nie przechowuje kopii zapasowych @render-docs-free, więc nie nadaje się do utrzymywania portfolio. Plany płatne są rozliczane oddzielnie dla każdej usługi, co daje łączny koszt rzędu kilkunastu dolarów miesięcznie @render-pricing.

Wdrożenie na platformie Render wymagałoby zmiany sposobu uruchamiania aplikacji. Nawet po tej zmianie koszty byłyby wyższe niż na serwerze VPS, a przeniesienie wdrożenia do innego dostawcy wymagałoby ponownej konfiguracji. Ograniczałoby to niezależność od dostawcy opisaną w rozdziale @chapter-existing-solutions.

=== Komputer lokalny

Ostatnim wariantem jest uruchomienie aplikacji na komputerze należącym do artysty, bez opłacania zewnętrznej usługi hostingowej. Wariant ten jest naturalnym rozszerzeniem lokalnego wypróbowania aplikacji za pomocą Docker Desktop, opisanego w @sec-docker.

Skrypt instalacyjny wymaga systemu Linux, więc komputer z systemem Windows potrzebuje podsystemu WSL albo maszyny wirtualnej. Publikacja witryny w internecie wymaga publicznego adresu IP lub usługi tunelowania, która udostępnia lokalny serwer w sieci. Komputer pełni w tym wariancie rolę serwera pracującego bez przerwy, więc nadaje się do tego stary komputer przeznaczony do tego zadania albo nowy komputer o małej mocy, kupiony jednorazowo.

Koszty tego wariantu obejmują jednorazowy zakup lub przeznaczenie komputera, bieżące opłaty za energię elektryczną oraz opłatę za stały adres IP albo usługę tunelowania. Dostępność witryny zależy ponadto od pracy komputera i łącza internetowego w miejscu zamieszkania artysty.

Wariant nadaje się do wypróbowania aplikacji i dla osób zainteresowanych samodzielnym utrzymaniem serwera. Jako miejsce stałego wdrożenia jest mniej przewidywalny niż wynajęta infrastruktura.

== Zestawienie dostawców <sec-hosting-comparison>

Pojedyncze cechy nie przesądzają o przydatności wariantu, więc zestawiono je według kryteriów opisanych wcześniej (@comparison-hosting).

#figure(
  table(
    columns: (2.6fr, 1.3fr, 1fr, 1fr, 1fr, 1.3fr),
    inset: (x: 6pt, y: 8pt),
    align: (left + top, center + top, center + top, center + top, center + top, center + top),
    table.header([Kryterium], [Hosting współdzielony], [Mikrus], [Hetzner], [Render], [Komputer lokalny]),

    [Uruchomienie wdrożenia bez przeróbek], [Nie], [Wymaga konfiguracji], [Tak], [Nie], [Tak],

    [Trwałe przechowywanie danych], [Nie dotyczy], [Tak], [Tak], [Wymaga konfiguracji], [Tak],

    [Praca bez usypiania usługi], [Nie dotyczy], [Tak], [Tak], [Nie], [Nie],

    [Własna domena], [Tak], [Wymaga konfiguracji], [Tak], [Tak], [Wymaga konfiguracji],

    [Znany z góry limit kosztów], [Tak], [Tak], [Tak], [Nie], [Nie dotyczy],
  ),
  caption: [Porównanie wariantów wdrożenia według ustalonych kryteriów],
) <comparison-hosting>

Rozwiązania różnią się przede wszystkim tym, czy wdrożenie da się uruchomić bez przeróbek. Hosting współdzielony odpada całkowicie, ponieważ nie pozwala uruchomić kontenerów Dockera, mimo że jego niska cena może przyciągać osoby bez wiedzy technicznej. Render również odpada, ponieważ platforma nie uruchamia plików Compose, a aplikacja nie przewiduje podłączania zewnętrznej bazy danych. Wdrożenie wymagałoby przerobienia, a nawet wtedy koszt pozostałby wielokrotnie wyższy niż na serwerze VPS.

Warianty VPS różnią się między sobą proporcją ceny do nakładu pracy. Mikrus jest najtańszym wariantem, w którym wdrożenie da się uruchomić, ale wymaga konfiguracji HTTPS poza skryptem instalacyjnym i uzależnia wystawienie witryny od usług dostawcy. Hetzner jest najtańszym wariantem, w którym skrypt instalacyjny obejmuje cały przebieg wdrożenia, więc jego roczny koszt jest wyższy, ale wdrożenie nie wymaga dodatkowych kroków.

Odrębnym kryterium jest przeniesienie wdrożenia do innego dostawcy. W wariancie VPS przeniesienie sprowadza się do odtworzenia tego samego wdrożenia na nowym serwerze wraz z danymi portfolio. Na platformie PaaS przeniesienie wymaga ponownej konfiguracji zgodnie z modelem kolejnego dostawcy, więc artysta za każdym razem powtarza pracę zależną od konkretnej platformy.

Komputer lokalny pozostaje wariantem wypróbowania. Wdrożenie jest tam możliwe, ale jego dostępność zależy od działania komputera i łącza w domu artysty.

Ponieważ skrypt instalacyjny przenosi wygodę platformy PaaS na serwer VPS, wybór dostawcy sprowadza się głównie do budżetu i akceptowanego nakładu pracy, a aplikacja pozostaje w każdym wariancie taka sama.

== Koszty wdrożenia <sec-hosting-costs>

Stałe wdrożenie wiąże się z dwoma rodzajami wydatków. Pierwszym jest usługa hostingowa albo odpowiadające jej koszty utrzymania własnego sprzętu. Drugim jest domena, którą artysta kupuje u rejestratora domen.

Cena domeny zależy od końcówki i rejestratora. Rejestr domeny .pl pobiera za odnowienie 50 zł netto rocznie @dns-pl, a rejestrator rozliczający bez marży oferuje domenę .com za około 11 dolarów rocznie @cloudflare-registrar. Rejestratorzy zwykle doliczają własną marżę, więc w praktyce odnowienie bywa droższe @domain-prices. Cena pierwszego roku bywa niższa dzięki promocjom @domain-prices. Domenę można też wykupić u dostawcy hostingu, lecz zakup u rejestratora pozwala przenieść ją razem z wdrożeniem do innego dostawcy.

W trybie domyślnym Caddy bezpłatnie pobiera i odnawia certyfikaty TLS, korzystając standardowo z urzędu certyfikacji Let's Encrypt @caddy-automatic-https. Artysta może natomiast wykupić u dostawcy opcjonalne usługi, takie jak monitoring.

@costs-table przedstawia roczny koszt poszczególnych wariantów, obejmujący hosting i domenę. Aby uprościć porównanie, koszt domeny przyjęto jednakowo we wszystkich wariantach, według ceny odnowienia rozliczanej bez marży. Kwoty dla Hetznera i Rendera przeliczono z euro i dolarów według średnich kursów NBP z 3 grudnia 2026 roku @nbp-eur @nbp-usd i zaokrąglono.

#figure(
  table(
    columns: (2.4fr, 1.4fr, 1.2fr, 1.4fr, 1.4fr, 1.4fr),
    inset: (x: 6pt, y: 8pt),
    align: (left + top, center + top, center + top, center + top, center + top, center + top),
    table.header([Koszt roczny], [Hosting współdzielony], [Mikrus 3.0], [Hetzner CX23], [Render], [Komputer lokalny]),

    [Hosting], [Nie dotyczy], [130 zł], [około 425 zł], [około 700 zł], [energia i sprzęt],

    [Domena], [Nie dotyczy], [50 zł], [50 zł], [50 zł], [50 zł],

    [Razem], [Nie dotyczy], [180 zł], [około 475 zł], [około 750 zł], [zależne od sprzętu],
  ),
  caption: [Roczny koszt wdrożenia w poszczególnych wariantach],
) <costs-table>

Różnica między najtańszym a najdroższym działającym wariantem jest kilkukrotna, ale każdy z nich pozostaje dostępny dla osoby indywidualnej. Przedstawione opłaty pokrywają cały okres utrzymania portfolio, ponieważ nie wiążą się z nimi stałe prace administracyjne. Artysta prowadzi portfolio samodzielnie w panelu, więc utrzymanie witryny nie wymaga płatnego wsparcia technicznego.

== Podsumowanie <sec-hosting-summary>

Wdrożenie sprowadza się do uruchomienia jednego polecenia instalacyjnego i skierowania domeny na serwer, a cały stan portfolio przechowuje jeden wolumen bazy danych. Hosting współdzielony odpada całkowicie, ponieważ nie pozwala uruchomić kontenerów Dockera. Platforma PaaS nie odpowiada sposobowi uruchamiania aplikacji. Serwer VPS jest jednocześnie najtańszym działającym wariantem i wariantem o najmniejszym nakładzie pracy przy wdrożeniu.

Wśród serwerów VPS wybór sprowadza się do proporcji ceny i nakładu pracy. Mikrus jest najtańszy, ale wymaga dodatkowej konfiguracji poza skryptem instalacyjnym. Hetzner kosztuje więcej, a skrypt obejmuje tam cały przebieg wdrożenia, więc wariant ten jest domyślnym wyborem. Komputer lokalny pozostaje darmowym etapem wypróbowania przed pierwszym wydatkiem.

