### Obiettivo

Estendere l'applicazione Flutter di base aggiungendo un nuovo modulo funzionale **Browser Film**.  
Questa valutazione esamina la tua capacità di:

- Integrare una nuova funzionalità in un codebase esistente
- Scrivere codice Flutter pulito, manutenibile e testabile
- Interagire con un'API REST esterna
- Dimostrare competenza nei test unitari, widget e di integrazione

Ti aspettiamo che dimostri sia fluenza tecnica che disciplina architetturale, coerente con le convenzioni del progetto. **Il testing è un criterio di valutazione primario** – ci aspettiamo una copertura e qualità dei test di livello produttivo. Valutazione Tecnica – Modulo Browser Film

---

## 🧩 Contesto del Progetto

Lavorerai su un **progetto Flutter preconfigurato** che include già:

- Autenticazione e gestione del profilo
- Navigazione stabilita usando `go_router`
- Architettura e struttura cartelle predefinite
- Gestione dello stato usando `Riverpod`
- Setup networking con `Dio` e pattern di gestione errori
- Setup dependency injection e utilità condivise

---

Il tuo compito è implementare la funzionalità **Film** come aggiunta modulare e testabile a questo codebase esistente.

## 🎯 Panoramica dell'Assegnazione

### Requisiti della Funzionalità

Implementa un nuovo modulo sotto:

```
lib/features/movies/
```

Questo modulo dovrebbe includere:

#### a. Schermata Lista Film

- Recuperare e visualizzare _film di tendenza_ usando [The Movie Database (TMDB) API](https://developer.themoviedb.org/docs).
- Ogni card del film dovrebbe mostrare:
  - Immagine poster
  - Titolo
  - Valutazione media
- Gestire gli stati di **caricamento**, **errore** e **vuoto** con eleganza.
- Includere capacità pull-to-refresh o reload.

#### b. Schermata Dettagli Film

- Quando si tocca un film, visualizzare:
  - Titolo, panoramica, data di rilascio, valutazione e immagine poster.
- Includere un pulsante toggle **"Preferito"**.
- Persistere i preferiti localmente usando una soluzione di storage appropriata.

#### c. Schermata Film Preferiti

- Visualizzare una lista dei film segnati come preferiti.
- Permettere agli utenti di rimuovere film dai loro preferiti.

#### d. Funzionalità di Ricerca

- Implementare una barra di ricerca nella Schermata Lista Film.
- Gestire gli stati di caricamento ed errore per i risultati di ricerca.

### Bonus (Opzionale)

- Paginazione o scroll infinito
- Implementare logica **debounce** nella funzionalità di ricerca per limitare le chiamate API.
- Animazioni e transizioni fluide

### Setup TMDB API

1. Registrare per una chiave API gratuita su [TMDB](https://www.themoviedb.org/settings/api)
2. Aggiungere la tua chiave API al progetto. **Proteggerla appropriatamente**.
3. Usare il pattern della classe `Endpoints` esistente in `lib/api/endpoints.dart`

---

## ⚙️ Requisiti Tecnici

| Categoria          | Descrizione                                                                                                                                                                               |
| ------------------ | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| **Architettura**   | Seguire il pattern modulare e a livelli del progetto. Posizionare il nuovo codice dentro `/lib/features/movies/`.                                                                         |
| **Networking**     | Usare `Dio` (già configurato). Sfruttare gli interceptor esistenti per stati di caricamento e gestione token. Gestire errori API e parsing robustamente usando il pattern `ApiException`. |
| **Gestione Stato** | Usare la soluzione di gestione stato del progetto.                                                                                                                                        |
| **Navigazione**    | Integrare le rotte nel sistema di navigazione esistente.                                                                                                                                  |
| **Persistenza**    | Usare una soluzione di storage locale appropriata disponibile nel progetto.                                                                                                               |
| **UI/UX**          | Mantenere coerenza con stili e pattern dell'app esistente.                                                                                                                                |

---

## 🧪 Requisiti di Testing

Il testing è **non negoziabile** e il **fattore di valutazione primario** in questa valutazione.

Incoraggiamo fortemente un approccio **Test-Driven Development (TDD)**: scrivi prima i test, poi implementa la funzionalità. Questo dimostra pratiche di sviluppo avanzate e aiuta ad assicurare una copertura completa.

### Copertura Test Richiesta

Devi includere test **completi** attraverso tutti i livelli:

#### 1. **Test Unitari** (Critico)

Scrivi test unitari per:

- **Livello Repository**: Testare tutte le operazioni sui dati con risposte API mock
  - Scenari di successo (es. recupero film di tendenza, ricerca film)
  - Scenari di errore (es. errori di rete, errori API, errori di parsing)
  - Casi limite (es. risultati vuoti, dati malformati)
- **Gestione stato**: Testare tutti i provider/notifier/controller
  - Transizioni di stato (caricamento → dati → errore)
  - Interazioni utente (toggle preferiti, refresh, ricerca)
  - Logica debounce per ricerca (se implementata)
- **Modelli**: Testare serializzazione/deserializzazione JSON
  - Parsing dati validi
  - Gestione campi mancanti o null
  - Gestione dati non validi
- **Storage locale**: Testare persistenza preferiti
  - Aggiunta/rimozione preferiti
  - Caricamento preferiti
  - Gestione errori di storage

#### 2. **Test Widget** (Critico)

Scrivi test widget per:

- **Schermata Lista Film**
  - Visualizzazione stato caricamento iniziale
  - Rendering dati riuscito (card film, immagini, titoli, valutazioni)
  - Stato errore con funzionalità retry
  - Gestione stato vuoto
  - Comportamento pull-to-refresh
  - Funzionalità ricerca (se implementata)
- **Schermata Dettagli Film**
  - Visualizzazione corretta informazioni film
  - Funzionalità pulsante toggle preferito
  - Persistenza stato attraverso i rebuild
- **Schermata Preferiti**
  - Visualizzazione film preferiti
  - Stato preferiti vuoto
  - Funzionalità rimozione preferiti

#### 3. **Test di Integrazione** (Opzionale)

Se il tempo lo permette, includi almeno un test di integrazione che dimostri:

- Flusso utente completo (es. navigazione → dettagli → aggiunta ai preferiti)
- Navigazione tra schermate
- Funzionalità end-to-end

#### **Standard di Qualità Test**

- **Usa `mocktail`** per mockare le dipendenze
- **Segui il pattern Robot** (vedi `test/base_robot.dart`) per i test widget
- **Punta ad alta copertura codice** (>80% è atteso per un ruolo senior)
- **Testa casi limite**, non solo percorsi felici
- **Usa nomi test descrittivi** che spieghino cosa viene testato
- **Organizza i test** con blocchi `group()` appropriati
- **Evita di testare dettagli implementativi** – concentrati sul comportamento
- **Assicurati che i test siano deterministici** e non dipendano da timing o stato esterno

---

## 📊 Criteri di Valutazione

| Area                                  | Peso | Criteri di Successo                                                                                                                                                                                                                                       |
| ------------------------------------- | ---- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| **Copertura e Qualità Testing**       | 40%  | Test unitari e widget completi che coprono tutti i livelli. Alta copertura codice (>80%). Uso appropriato del mocking. I test dimostrano mentalità TDD. Casi limite e scenari di errore ben coperti. I test sono manutenibili e seguono le best practice. |
| **Architettura e Struttura**          | 20%  | Il codice si integra perfettamente con i moduli esistenti e segue le convenzioni stabilite. Chiara separazione delle responsabilità. Layering appropriato (data/domain/presentation).                                                                     |
| **Qualità del Codice**                | 15%  | Codice Dart/Flutter leggibile, coerente e idiomatico. Uso appropriato di async/await. Gestione errori pulita. Ben strutturato e manutenibile.                                                                                                             |
| **Integrazione API e Gestione Async** | 10%  | Livello networking chiaro, comportamento async corretto, gestione errori robusta. Uso appropriato del setup Dio esistente e pattern errori.                                                                                                               |
| **Implementazione UI/UX**             | 10%  | Interfaccia pulita e coerente con feedback appropriato per stati di caricamento ed errore. Segue i pattern di design esistenti.                                                                                                                           |
| **Documentazione e Chiarezza**        | 5%   | README chiaro che spiega approccio, decisioni di design, strategia testing e come eseguire i test. Commenti al codice dove necessario.                                                                                                                    |

---

## Deliverable

La tua sottomissione deve includere:

1. **Codice Sorgente**

   - Implementazione completa della funzionalità Film sotto `lib/features/movies/`
   - Tutti i modelli, repository, provider e componenti UI necessari
   - Integrazione con navigazione e architettura esistenti

2. **Suite Test Completa**

   - Test unitari sotto `test/features/movies/`
   - Test widget per tutte le schermate
   - Mock e utilità di test
   - Tutti i test devono passare quando si esegue `flutter test`

3. **Documentazione**
   - Un SOLUTION.md che spiega:
     - Il tuo approccio e decisioni di design
     - Struttura del nuovo modulo

---

## 🕒 Sforzo Atteso

Sforzo stimato: **6–8 ore**

**Nota sugli Strumenti di Sviluppo**: Sei libero di usare strumenti di sviluppo moderni inclusi assistenti AI (GitHub Copilot, ChatGPT, Claude, ecc.). Valutiamo l'efficienza e l'uso efficace degli strumenti disponibili. Tuttavia, sarai valutato sulla **qualità, comprensione e manutenibilità** della tua soluzione finale. Quindi assicurati di rivedere e raffinare accuratamente qualsiasi codice generato dall'AI per soddisfare gli standard di produzione.

**Importante**: Concentrati sulla **qualità piuttosto che sulla quantità**. Preferiamo:

- Meno funzionalità con eccellente copertura test
- Codice ben strutturato e manutenibile
