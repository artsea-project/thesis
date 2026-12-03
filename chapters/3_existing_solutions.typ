= Analiza istniejących rozwiązań (Benjamin Jurewicz) <chapter-existing-solutions>

W rozdziale @chapter-aim-and-scope określono problematykę niniejszej pracy. Artyści, studenci uczelni artystycznych i małe galerie potrzebują profesjonalnej obecności w sieci, jednak brak umiejętności programistycznych uniemożliwia im samodzielne zbudowanie witryny, a koszty zatrudnienia programistów stanowią barierę wejścia dla niezależnych twórców. Alternatywa w postaci rozproszonych profili w mediach społecznościowych prowadzi z kolei do niespójnego wizerunku. Odpowiedzią na te trudności mają być narzędzia typu "no-code", dlatego w niniejszym rozdziale przeanalizowano istniejące rozwiązania tego rodzaju pod kątem potrzeb artysty budującego portfolio internetowe. Wynikiem analizy jest wskazanie luki, której wypełnienie stanowi cel proponowanego systemu.

== Dostępne rozwiązania

=== Canva Websites

Canva Websites umożliwia publikowanie projektów przygotowanych w Canvie jako witryn internetowych, z wykorzystaniem bezpłatnej domeny, domeny kupionej lub już posiadanej przez użytkownika.
Narzędzie oferuje wizualne tworzenie stron statycznych metodą przeciągania i upuszczania elementów, bez konieczności znajomości programowania.
W ramach konta Canva Free użytkownik może utrzymywać do pięciu opublikowanych witryn na bezpłatnej domenie.
Witryna opublikowana na tym koncie zawiera stopkę "Designed with Canva", której nie można usunąć w planie bezpłatnym.
Canva oferuje tylko podstawowe możliwości dodania funkcjonalności do elementów.
Wspiera proste animacje oraz hiperłącza do podstron.
W efekcie strony przypominają portfolio papierowe lub prezentacje PowerPoint, z niewielkim dostosowaniem do wielu rozmiarów ekranu @canva-website-builder.

=== Squarespace

Squarespace udostępnia zaawansowany edytor pozwalający dodawać treści metodą przeciągania i upuszczania, bez bezpośredniego edytowania kodu.
Personalizacja obejmuje między innymi ustawienia właściwe dla wybranego układu początkowego, dostosowanie kolorów i czcionek, przemieszczanie bloków treści oraz dodawanie nowych sekcji strony.
Subskrypcja Squarespace obejmuje utrzymywanie witryny na infrastrukturze dostawcy (ang. hosting).
Usługa oferuje możliwość wykupienia własnej domeny lub użycia domeny już posiadanej przez użytkownika.
Możliwe jest stworzenie własnej strony w planie darmowym, jednak jej publikacja wymaga wykupienia planu płatnego @squarespace-portfolio-guide.

=== Behance

Platforma Behance reprezentuje inne podejście do tworzenia portfolio.
Pozwala prezentować twórczość w postaci profilu zawierającego projekty, przy czym projekt jest zbiorem obrazów, filmów i innych treści cyfrowych powiązanych tematem lub procesem twórczym.
Każdy projekt ma własny adres internetowy oraz liczniki wyświetleń i wyrazów uznania, a użytkownicy mogą wzajemnie obserwować swoje profile.
Projekt może też mieć kilku współautorów posiadających konto w serwisie Behance.
Behance nie ogranicza liczby projektów tworzonych przez użytkownika na bezpłatnym koncie @behance-intro.
Pod tym względem Behance funkcjonuje podobnie do typowej platformy społecznościowej, gdzie profilem użytkownika jest portfolio.
Platforma oferuje również funkcjonalność kierowaną do osób poszukujących profesjonalnych artystów, umożliwiając publikację ofert pracy w branżach kreatywnych.

=== WordPress

WordPress umożliwia tworzenie różnych rodzajów witryn, w tym profesjonalnego portfolio, oraz dostosowywanie ich za pomocą motywów określających wygląd i wtyczek rozszerzających funkcjonalność.
Dostępne są tysiące wtyczek rozszerzających możliwości systemu, dzięki czemu zakres funkcjonalności zależy głównie od dobranej konfiguracji.
Oprogramowanie można pobrać i zainstalować samodzielnie. Gotową witrynę można opublikować na wybranym hostingu pod własną domeną.
WordPress jest dystrybuowany na licencji GPL, która pozwala instalować, użytkować, modyfikować i rozpowszechniać oprogramowanie, a także wykorzystywać jego kod w projektach komercyjnych, bez opłat licencyjnych @wordpress-features.

== Porównanie rozwiązań

Pojedyncze cechy nie przesądzają o przydatności rozwiązania, więc w tabeli #ref(<tab-comparison-platforms>, supplement: none) porównano rozwiązania według kryteriów istotnych dla artysty, takich jak przeznaczenie dla artystów, łatwość zarządzania pracami i ich przeglądania, możliwość bezpłatnego wypróbowania oraz warunki publikowania i utrzymania witryny.
Zestawienie pozwala ustalić, które kryteria spełnia każde z rozwiązań, i wskazać, w jakich obszarach rozwiązania te różnią się między sobą.

#figure(
  table(
    columns: (2.0fr, 1fr, 1fr, 1fr, 1fr),
    inset: (x: 6pt, y: 8pt),
    align: (left + top, center + top, center + top, center + top, center + top),
    table.header([Kryterium], [Canva Websites], [Squarespace], [Behance], [WordPress]),

    [Przeznaczenie dla artystów], [Nie], [Nie], [Tak], [Nie],

    [CMS do zarządzania pracami], [Nie], [Nie], [Tak], [Wymaga konfiguracji],

    [Filtrowanie prac według kategorii i tagów], [Nie], [Nie], [Nie], [Wymaga konfiguracji],

    [Możliwość bezpłatnego wypróbowania], [Tak], [Tak], [Tak], [Tak],

    [Bezpłatne publikowanie gotowej witryny], [Tak], [Nie], [Nie dotyczy], [Nie],

    [Hosting wybrany przez użytkownika], [Nie], [Nie], [Nie], [Tak],

    [Własna domena], [Tak], [Tak], [Nie], [Tak],

    [Publicznie dostępny kod źródłowy], [Nie], [Nie], [Nie], [Tak],

    [Publikowanie bez konfiguracji technicznej], [Tak], [Tak], [Tak], [Nie],
  ),
  caption: [Porównanie opisanych rozwiązań według ustalonych kryteriów],
) <tab-comparison-platforms>

Rozwiązania różnią się przede wszystkim kosztami publikacji i utrzymania witryny.
Canva udostępnia bezpłatne publikowanie gotowej witryny w subdomenie `my.canva.site`, ale wiąże publikację z własną infrastrukturą i nie pozwala wybrać hostingu.
Squarespace wymaga opłacenia subskrypcji, by w ogóle opublikować stronę, i również utrzymuje ją na infrastrukturze dostawcy.
Behance pozwala bezpłatnie prowadzić profil z pracami, jednak nie jest to samodzielna witryna internetowa pod własną domeną, lecz profil w serwisie platformy.
WordPress jako bezpłatne oprogramowanie nie narzuca kosztów samej aplikacji. Użytkownik płaci jedynie za hosting i domenę, które może wykupić u dowolnego dostawcy.

Odrębnym kryterium jest przetestowanie rozwiązania przed zapłaceniem.
Canva, Squarespace i Behance udostępniają bezpłatne warianty lub okresy próbne.
WordPressa można wypróbować lokalnie na własnym komputerze bez wykupywania hostingu.

Rozwiązania różnią się także prostotą zarządzania pracami artysty.
Canva i Squarespace wymuszają ręczne ustawianie pracy w galerii i dodawanie zdjęć.
Dodatkowo artysta sam utrzymuje spójność powtarzalnych elementów portfolio, na przykład podstron z detalami prac, więc każdą zmianę ich wyglądu musi wykonać osobno na wszystkich podstronach.
Behance wymusza ręczne konfigurowanie wyglądu każdej dodanej pracy.
Pozwala to artyście dostosować wygląd strony prezentującej prace do samej pracy artysty, ale utrudnia zachowanie spójnego stylu między głównym profilem artysty a stronami prezentującymi jego poszczególne prace.
WordPress może zapewnić ustrukturyzowane zarządzanie pracami, lecz dopiero po skonfigurowaniu systemu, na przykład dodaniu wtyczki działającej jako galeria prac.

Ponadto Canva, Squarespace i Behance nie oferują łatwego filtrowania prac osobie przeglądającej portfolio artysty.
Utrudnia to znalezienie prac, które pomogłyby ocenić, czy artysta będzie dobrym wyborem do wykonania zlecenia.
WordPress wymaga konfiguracji, by oferować podobną funkcjonalność.

== Luka w analizowanych rozwiązaniach

Na podstawie porównania lukę określono jako brak w opisanych wariantach połączenia trzech cech.
Pierwszą z nich jest gotowa obsługa portfolio pojedynczego artysty, obejmująca system zarządzania pracami z filtrowaniem według kategorii i tagów.
Drugą jest personalizacja ograniczona do tego zastosowania.
Trzecią jest bezpłatne oprogramowanie z publicznie dostępnym kodem źródłowym, możliwe do uruchomienia na wybranej infrastrukturze.

Każde z rozwiązań pokrywa zdefiniowany zestaw cech tylko częściowo.
Canva, Squarespace i Behance wiążą publikację z infrastrukturą własnej platformy i nie oferują gotowego filtrowania prac według kategorii i tagów, a WordPress zapewnia niezależność infrastruktury i otwarty kod, lecz dopiero konfiguracja pozwala osiągnąć w nim podobną obsługę portfolio.
Zidentyfikowana luka dotyczy artysty bez doświadczenia w programowaniu, który chce samodzielnie zarządzać swoimi pracami i nadać stronie indywidualny charakter, nie potrzebując przy tym uniwersalnego środowiska do projektowania witryn.
Zależy mu również na rozwiązaniu, które pozwala ograniczać koszty w długim okresie, między innymi dzięki łatwemu przeniesieniu portfolio do innego dostawcy hostingu.
Zestawienie pokazuje, że żadne z opisanych rozwiązań nie łączy tych cech w gotowej do użycia formie. Wypełnienie tej luki jest celem rozwiązania zaproponowanego w niniejszej pracy.
