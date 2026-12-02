= Abstract

#set text(lang: "en", region: "GB")

Artists increasingly choose the Internet to present their work, yet people with limited technical knowledge find it difficult to create their own website. Hiring a developer involves high costs, while the website builders available online are not designed specifically for creating portfolios and only partly meet an artist's needs. Using such a builder also ties the artist to the infrastructure of a given platform, and configuring a website with it can be very time-consuming.

The aim of this thesis was to design and implement a content management system intended for a single artist. The scope covered requirements analysis, interface design, implementation of the application and its evaluation. The resulting application, ArtSea, consists of a public website available in two languages, Polish and English, and an artist panel. The panel is used to manage the content displayed in the public portfolio: adding works, assigning categories and tags to them, adding biographical information about the artist and changing the appearance of the website by choosing fonts and colours and arranging works on the home page in a Bento grid. The application can be run on a server chosen by the artist.

The project was carried out using a hybrid model. Requirements, the data model and mock-ups were prepared at the beginning, and the implementation proceeded incrementally. The system was built with TypeScript, the Next.js framework and a PostgreSQL database. The correctness of the application was verified with unit, integration and end-to-end (E2E) tests run in a CI pipeline. Usability was assessed in a study with the target group, which consisted of five people who performed tasks from a test scenario while commenting aloud on their actions and doubts.

All participants managed to configure their portfolio on their own, and adding a single work took them about 3.5 minutes on average. All automated tests passed. The results confirm that the developed system allows a non-technical person to publish their portfolio independently. Feedback collected during the study points to areas for further development, such as ready-made Bento layouts and adding several works at once.

== Keywords:
artist portfolio, content management system, web application, Next.js, PostgreSQL, usability testing

== Field of science and technology in accordance with OECD requirements:
engineering and technology; electrical, electronic and information engineering
