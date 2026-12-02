= Materiały uzupełniające <appendix-materials>

== Udział autorów <appendix-contributions>

W poniższej tabeli przedstawiono zestawienie zadań zrealizowanych przez poszczególnych członków zespołu podczas tworzenia projektu ArtSea.

#[
  #show figure.where(kind: table): set block(breakable: true)
  #figure(
    caption: [Zestawienie wkładu autorów w realizację projektu ArtSea],
    kind: table,
    table(
      columns: (auto, auto,auto),
      align: (center + top, left + top, left + top),
      table.header(repeat: true, [*Lp.*], [*Osoba odpowiedzialna*], [*Zadanie*]),

      // Benjamin Jurewicz
      [1], [Benjamin Jurewicz], [Dobór stosu technologicznego i architektura rozwiązania],
      [2], [Benjamin Jurewicz], [Dokumentacja procedury pierwszego logowania],
      [3], [Benjamin Jurewicz], [Sekcja bento na stronie głównej i serwowanie mediów],
      [4], [Benjamin Jurewicz], [Dynamiczne fonty motywu z bazy danych],
      [5], [Benjamin Jurewicz], [Dynamiczne kolory motywu z bazy danych],
      [6], [Benjamin Jurewicz], [Uwierzytelnianie i tworzenie konta administratora],
      [7], [Benjamin Jurewicz], [Konfiguracja potoków CI (formatowanie, linting, typy, konwencje i testy)],
      [8], [Benjamin Jurewicz], [Skrypt wdrożeniowy],

      // Lidia Zawrzykraj
      [9], [Lidia Zawrzykraj], [Przypadki użycia dla części publicznej portfolio],
      [10], [Lidia Zawrzykraj], [Kryteria akceptacyjne i zakres MVP],
      [11], [Lidia Zawrzykraj], [Stworzenie całej makiety aplikacji w środowisku Figma],
      [12], [Lidia Zawrzykraj], [Górne menu nawigacyjne],
      [13], [Lidia Zawrzykraj], [Menu i układ panelu administratora],
      [14], [Lidia Zawrzykraj], [Dokumentacja uruchomienia projektu],
      [15], [Lidia Zawrzykraj], [Strona portfolio z filtrowaniem i siatką masonry],
      [16], [Lidia Zawrzykraj], [Ekran edycji profilu w panelu administratora],
      [17], [Lidia Zawrzykraj], [Dwujęzyczność serwisu publicznego (PL/EN)],
      [18], [Lidia Zawrzykraj], [Ekran układu i personalizacji w panelu administratora],
      [19], [Lidia Zawrzykraj], [Strona główna panelu administratora],
      [20], [Lidia Zawrzykraj], [Ikona aplikacji (favicon)],

      // Marta Kociszewska
      [21], [Marta Kociszewska], [Specyfikacja wymagań funkcjonalnych i jakościowych],
      [22], [Marta Kociszewska], [Przypadki użycia dla artysty],
      [23], [Marta Kociszewska], [Wstępny projekt bazy danych oraz diagramy ERD],
      [24], [Marta Kociszewska], [Instrukcja obsługi systemu oraz scenariusz testowy ewaluacji],
      [25], [Marta Kociszewska], [Projekt i wdrożenie schematu bazy danych],
      [26], [Marta Kociszewska], [Konfiguracja narzędzi jakości kodu],
      [27], [Marta Kociszewska], [Skrypt dodający demonstracyjne dane do bazy danych],
      [28], [Marta Kociszewska], [Stopka strony publicznej],
      [29], [Marta Kociszewska], [Strona szczegółowego widoku dzieła],
      [30], [Marta Kociszewska], [Podstrona „O mnie”],
      [31], [Marta Kociszewska], [Karuzela zdjęć w galerii projektu],
      [32], [Marta Kociszewska], [Zarządzanie kategoriami prac w panelu administratora],
      [33], [Marta Kociszewska], [Zarządzanie pracami w panelu administratora],
    ),
  ) <tab:author-contributions>
]
== Scenariusz i instrukcja badania użyteczności systemu <appendix:a>


==== Zasady badania

Przedmiotem badania jest użyteczność aplikacji ArtSea. Podczas wykonywania zadań prosimy o głośne wypowiadanie swoich myśli i uwag. Mów na bieżąco, czego szukasz, co wydaje Ci się intuicyjne, a czego nie rozumiesz. Moderator nie będzie podpowiadał, ale w każdej chwili możesz korzystać z dostarczonej instrukcji obsługi systemu.

==== Przygotowane materiały

Razem z instrukcją otrzymałeś/aś plik `materialy-testowe.zip` z przykładowymi zdjęciami prac i zdjęciem profilowym. Użyj ich do stworzenia portfolio. Możesz również użyć własnych materiałów.

==== Scenariusz

Jesteś młodym artystą, który za tydzień zgłasza się na wystawę i potrzebuje szybko przygotować spójne portfolio online. Właśnie otrzymałeś/aś dostęp do aplikacji ArtSea oraz instrukcję obsługi. Twoim celem jest stworzenie gotowej wizytówki swoich prac, którą będziesz mógł/mogła wysłać kuratorowi:

1. Zarejestruj się w systemie.
2. Uzupełnij swój profil artysty: zdjęcie, biografia, linki do mediów społecznościowych i dane kontaktowe.
3. Dodaj co najmniej trzy swoje prace wraz z plikami, opisem, kategorią i tagami.
4. Dostosuj wygląd portfolio (układ prac oraz kolorystykę i czcionki) tak, aby pasował do Twojego stylu.
5. Zapisz zmiany i sprawdź na stronie publicznej, czy portfolio wygląda dokładnie tak, jak chcesz je pokazać odbiorcy.

==== Zakończenie

Gdy uznasz, że Twoje portfolio jest gotowe do wysłania kuratorowi, poinformuj moderatora o zakończeniu zadania.

== Instrukcja obsługi systemu <appendix:b>

#for page-number in range(1, 52) {
  image(
    "ArtSea_Portfolio_Instrukcja_Obslugi.pdf",
    page: page-number,
    width: 100%,
    height: 30%,
    fit: "contain",
  )

  if (calc.rem(page-number, 3) == 0 and page-number != 51) {
    pagebreak()
  }
}
