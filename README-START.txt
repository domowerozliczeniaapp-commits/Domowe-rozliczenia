DOMOWE ROZLICZENIA PREMIUM 4.3 — PODGLĄD TESTOWY

STATUS: eksperymentalna paczka izolowana, nie jest wydaniem produkcyjnym.

BEZPIECZEŃSTWO
- Nie zawiera config.js ani kluczy Supabase.
- Nie ładuje biblioteki Supabase.
- Nie loguje się i nie pobiera danych produkcyjnych.
- Zmiany wprowadzone podczas testu istnieją tylko w pamięci przeglądarki i znikają po odświeżeniu.
- Widoki mieszkańca, publiczny i wspólny są celowo wyłączone.
- Nie wykonuj migracji SQL i nie publikuj tej paczki na produkcji.

URUCHOMIENIE
1. Rozpakuj ZIP.
2. Otwórz index.html w przeglądarce.
3. Sprawdź układ i działanie interfejsu. Dane nie są trwale zapisywane.

OGRANICZENIA
To jest wyłącznie pierwszy etap izolacji UI. Nie zawiera jeszcze panelu administratora, mechanizmu aktualizacji ani pełnej walidacji funkcji. Przed kolejnym etapem wymagane są testy w środowisku preview Cloudflare oraz osobna, bezpieczna architektura backendu.
