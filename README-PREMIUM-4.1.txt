DOMOWE ROZLICZENIA PREMIUM 4.1
===============================

KOLEJNOŚĆ WDROŻENIA
1. Zrób eksport JSON w aplikacji oraz kopię aktualnych plików hostingu.
2. W Supabase SQL Editor uruchom WYŁĄCZNIE premium-4.1-migration.sql (jeden raz).
   Nie uruchamiaj ponownie migracji 2.0, 3.0 ani 4.0, jeśli zostały już wcześniej wykonane.
3. Wgraj wszystkie pliki z archiwum jako jeden deployment.
4. Zachowaj swój dotychczasowy config.js z adresem Supabase i kluczem publicznym.
5. Po wdrożeniu sprawdź logowanie, rachunki, gaz, wodę, indywidualne linki, wspólny link i kopie.

ZMIANY 4.1
- Przegląd bez rocznych/miesięcznych statystyk i bez sekcji ostatnich rachunków.
- Historia rachunków uporządkowana w rozwijane grupy miesięczne z sumą.
- Podliczniki: GAZ (licznik główny i 3 podliczniki) oraz WODA (wyłącznie licznik główny).
- Usunięto z widoku gazu porównanie/kontrolę licznika głównego z podlicznikami. Dotychczasowe odczyty pozostają zachowane.
- Szablony i Mieszkańcy dostępne z poziomu Ustawień.
- PDF: zestawienie całego domu za wybrany miesiąc, jeden dokument z osobnymi sekcjami mieszkańców za wybrany miesiąc oraz indywidualny PDF mieszkańca.
- Wspólny link tylko do odczytu: lista rachunków wybranego miesiąca i karty wszystkich mieszkańców z kwotami i statusem. Link można skopiować lub unieważnić.
- Dotychczasowe indywidualne linki mieszkańców pozostają dostępne i nie są zmieniane.
- Archiwum rachunków według miesięcy, porównanie miesięcy i historia 30 kopii zapasowych z przywracaniem.
- Ulepszone układy mobilne.
- Bez przypomnień o płatnościach i bez kontroli odczytów.

WAŻNE
- Migracja 4.1 dodaje wyłącznie tabelę tokenów wspólnego podglądu i funkcję RPC do odczytu ograniczonego zestawienia. Nie usuwa istniejących tokenów mieszkańców ani danych.
- Wspólny link daje posiadaczowi wgląd w kwoty wszystkich mieszkańców. Można go unieważnić w Ustawieniach.
- PDF otwiera okno drukowania przeglądarki; wybierz w nim „Zapisz jako PDF”.
- Nie wykonano wdrożenia na żywym Cloudflare ani testu na Twojej bazie. Najpierw wykonaj migrację, następnie deployment i testy.
