# PezzaliHub 3D · MetaVerso

Hub 3D navigabile dell'ecosistema **PezzaliHub**: un avatar cammina in una piazza virtuale e ogni app è un portale luminoso. Ci si avvicina, si apre la scheda, si entra nell'app. Gli altri visitatori collegati appaiono in tempo reale, ognuno con la propria nazione.

**Live:** https://www.alessandropezzali.it/hub3d/

## Costo: zero

| Parte | Soluzione | Costo |
|---|---|---|
| Grafica 3D | [Three.js](https://threejs.org) 0.149 da CDN, avatar e scena generati nel codice (nessun modello esterno) | 0 € |
| Hosting | GitHub Pages | 0 € |
| Visitatori in tempo reale | [Supabase Realtime](https://supabase.com/docs/guides/realtime) (broadcast + presence), piano gratuito, regione UE | 0 €, serve un account Supabase gratuito |

Tutto è in un unico file: `index.html`. Nessuna build, nessuna dipendenza da installare.

## Sotto la piazza: Città o Terra

Sotto il titolo c'è il selettore **Città / Terra** (la scelta resta salvata nel browser). Il pavimento è di vetro.

**Città** (predefinita): vista dall'alto, senza aereo, di una città notturna nello stile di CITY FLIGHT di ATMOSPHERA. È generata nel browser (nessun file da scaricare): grattacieli con finestre calcolate nello shader, viali con lampioni e traffico, guglie luminose. Scorre sotto la piazza come in volo. Città dimostrativa, non reale.

## La Terra sotto la piazza

Il pavimento è di vetro: sotto si vede la Terra, come in ATMOSPHERA.

- **Giorno:** NASA Earth Observatory, *Blue Marble: Next Generation* (ottobre 2004). **Notte:** NASA Earth Observatory, *Earth at Night / Black Marble 2016*. File in `textures/` (2048×1024, gli stessi di ATMOSPHERA; fonti e licenza in ATMOSPHERA/DATA_SOURCES.md). L'uso delle immagini NASA non implica alcuna approvazione da parte della NASA.
- Il **Sole è nella posizione reale** del momento (declinazione e ora UTC): giorno, notte e luci delle città sono quelli di adesso.
- All'apertura sotto la piazza c'è l'**Italia**; poi la Terra scorre lentamente, come in volo (ferma con "riduci movimento" attivo nel sistema).
- Le **nuvole sono illustrative** (rumore procedurale), non dati meteo reali.

## Comandi

- **Computer:** WASD o frecce per camminare, trascina per ruotare la visuale, clicca un portale o un punto del pavimento per andarci.
- **Telefono:** joystick in basso a sinistra, tocca un portale per andarci, trascina per ruotare.
- In alto a destra si sceglie il colore dell'avatar (resta salvato nel browser).
- Sotto: il contatore dei visitatori (es. "3 online · IT 2 · DE 1"), che è anche il pulsante per diventare invisibili, e la "i" con l'informativa privacy.

I visitatori sono solo persone vere: nessun visitatore simulato.

## Chat

- **Saluta:** frasi rapide predefinite (👋 Ciao!, "Da dove ti colleghi?", "Ci vediamo in Officina 3D"…), visibili a tutti come fumetto sopra l'avatar.
- **Chat della piazza:** i messaggi arrivano a tutti i visitatori collegati, da qualunque posizione e nazione. Fumetto sopra l'avatar + riquadro con gli ultimi 4 messaggi. Sul telefono la chat si apre con 💬, che si accende quando arriva un messaggio.
- **Protezioni:** massimo 140 caratteri, un messaggio ogni 3 secondi (controllato anche da chi riceve), parolacce mascherate, link/indirizzi/numeri lunghi bloccati, pulsante *Silenzia* su ogni messaggio. Chi è invisibile non può scrivere.
- **Nessun salvataggio:** i messaggi passano dal canale Realtime e spariscono; niente database. Per frasi rapide e testo le liste sono in `index.html` (`PRESETS`, `BAD`).
- Limite noto: i filtri girano nel browser, quindi chi conosce il codice può aggirarli. Per una moderazione lato server si può aggiungere una Edge Function Supabase (piano gratuito).

## Stanza Agente e Guida

Sul pavimento, sotto l'installazione, un ologramma circolare ruota con il loop RAGIONA → AGISCI → OSSERVA; quando la Guida è al lavoro gira più veloce.

Al centro della piazza c'è il ciclo di un agente: **Ragiona → Agisci → Osserva**, con un impulso luminoso che si ferma sulla fase attiva. Sul pavimento la differenza in una riga: la chat risponde e si ferma, l'agente ripete il ciclo.

Se entri al centro del loop si accende il **cervello dell'agente**: ti saluta, ti presenta la Guida e lei ti viene incontro (una volta al minuto al massimo).

Accanto c'è la **Guida** (avatar viola).
Se scrivi «libro» o «agenti», ti porta al portale del libro *Agenti*, segnato «In arrivo» finché non è pubblicato. Avvicinati e scegli un obiettivo, oppure scrivilo:

1. **Ragiona:** sceglie il portale con regole scritte in `index.html` (`RULES`, `GOALS`). Se nessuna regola corrisponde, dice che non agisce.
2. **Agisci:** cammina fino al portale e ti porta con sé.
3. **Osserva:** misura quanti metri ti mancano finché la distanza arriva a zero.
4. Non apre mai l'app al posto tuo: il pulsante lo premi tu. È il "blocco di sicurezza" dell'agente.

Costo zero: nessuna IA esterna, nessuna chiamata a pagamento, quello che scrivi alla Guida non esce dal browser. Per aggiungere una regola basta una riga in `RULES`: `[/parola|altra/, indiceApp, 'motivo']`.

## Aggiungere o modificare un'app

In `index.html` modifica l'array `APPS`:

```js
{n:'NOME', t:'Categoria', d:'Descrizione breve.', u:'https://indirizzo-app'}
```

Con `u:''` il portale diventa ambra e mostra "In arrivo".

## Attivare la piazza condivisa (Supabase)

1. Crea un account gratuito su https://supabase.com e un nuovo progetto, regione **Central EU (Frankfurt)**.
2. In *Project Settings → API* copia **Project URL** e la chiave **publishable** (o *anon*). È una chiave pubblica, fatta apposta per stare nel browser.
3. In `index.html`, nel modulo in fondo, incollale in `SUPABASE_URL` e `SUPABASE_KEY`.

Senza queste due righe l'hub funziona lo stesso e mostra "Piazza condivisa in arrivo".

Non servono tabelle né codice lato server: si usa solo il canale Realtime pubblico `piazza`. Ogni visitatore invia la posizione al massimo 5 volte al secondo e solo quando si muove, più un segnale ogni 3 secondi. Il piano gratuito regge fino a 200 visitatori collegati insieme e ha un tetto mensile di messaggi: con il traffico normale di un hub basta, ma se diventa molto frequentato conviene ridurre la frequenza di invio.

Nota: Supabase mette in pausa i progetti gratuiti inattivi per una settimana; si riattivano dalla dashboard.

## Privacy

- **IP nascosto:** i visitatori non si collegano tra loro, passa tutto dal server Supabase in UE. Nessun visitatore può vedere l'IP di un altro.
- **Nazione senza IP:** è stimata nel browser dal fuso orario (es. `Europe/Rome` → Italia), con la lingua del browser come riserva. Nessuna geolocalizzazione via IP.
- **Dati condivisi:** solo posizione, rotazione, colore e nazione dell'avatar, con un codice casuale che cambia a ogni visita. Nessun nome, nessun cookie, nulla salvato su database.
- **Invisibilità:** il contatore in alto rende invisibili agli altri, continuando a vederli.
- Nel browser resta salvato solo il colore scelto per l'avatar (`localStorage`, uso tecnico).
- Supabase riceve l'IP di chi si collega, come qualunque server web: va citato nella privacy policy del sito come fornitore.

## Dominio personalizzato

L'hub è servito su `www.alessandropezzali.it/hub3d/`. Per un sottodominio dedicato (es. `hub3d.pezzalihub.app`): record DNS **CNAME** `hub3d` → `pezzaliapp.github.io`, poi Settings → Pages → Custom domain.

## Prossimi passi possibili

- Stanza **Officina 3D** dentro l'hub: le macchine di [officina-3d-realistica](https://github.com/pezzaliapp/officina-3d-realistica) visibili già nella piazza.
- Saluti/emote rapide tra visitatori.
- Installazione come PWA.

## Diagnosi a ciclo chiuso

In `diagnosi/` c'è una prima diagnosi guidata per equilibratrice, smontagomme e sollevatore, raggiungibile dal portale **Diagnosi** o chiedendo alla Guida («la macchina non va»). Funziona a regole, una domanda alla volta: sceglie la domanda che esclude più ipotesi, mostra la distanza dall'obiettivo, si ferma dopo tre risposte senza progressi e propone il tecnico. Solo controlli che il manuale di solito lascia all'utilizzatore; nessun marchio, nessuna IA esterna, costo zero.

## Vista

Zoom con la rotellina, il pizzico sul telefono, i tasti + e − o i pulsanti a destra; il pulsante ⛶ apre lo schermo intero.

## Preventivo in tasca

Il portale **Preventivo in tasca** porta all'app per i preventivi (prodotti, trasporto, rata di noleggio) con la schermata *Margine garantito*. La Guida ci accompagna se le scrivi «preventivo», «sconto» o «margine».

## Bacheca

Portale **Bacheca** in piazza e pagina `bacheca/`: una buca delle lettere da cui l'autore invia documenti (PDF, immagini, Word, Excel, PowerPoint, fino a 50 MB) dal Mac o dal telefono. Chi è in piazza in quel momento vede subito «📎 Alessandro ha condiviso…»; chi entra dopo trova la novità segnalata. I visitatori scaricano soltanto: non caricano nulla.

Funziona con Supabase (lo stesso progetto della piazza, piano gratuito): tabella `bacheca` per titoli e note, spazio file `bacheca` per i documenti, accesso dell'autore con link via email.

**Impostazione, una volta sola**

1. Supabase › *SQL Editor*: incolla `bacheca/impostazione.sql`, metti la tua email nella riga indicata, *Run*.
2. *Authentication › Users › Add user*: la stessa email (con *Auto Confirm User*).
3. *Authentication › URL Configuration › Redirect URLs*: aggiungi `https://www.alessandropezzali.it/hub3d/bacheca/**`.

**Inviare un documento**: apri la Bacheca (dal portale o da `/hub3d/bacheca/`), in fondo «Sei l'autore? Accedi», ricevi il link per email e toccalo sullo stesso dispositivo. Da lì in poi trovi «📎 Invia un documento»: scegli il file, titolo, due righe facoltative, *Invia*. In piazza, sul portale Bacheca, compare anche il pulsante «📎 Invia un documento». Ogni documento si può togliere con «Togli dalla bacheca».
