# PezzaliHub 3D

Hub 3D navigabile dell'ecosistema **PezzaliHub**: un avatar cammina in una piazza virtuale e ogni app è un portale luminoso. Ci si avvicina, si apre la scheda, si entra nell'app. Gli altri visitatori collegati appaiono in tempo reale.

**Live:** https://www.alessandropezzali.it/hub3d/

## Costo: zero

| Parte | Soluzione | Costo |
|---|---|---|
| Grafica 3D | [Three.js](https://threejs.org) 0.149 da CDN, avatar e scena generati nel codice (nessun modello esterno) | 0 € |
| Hosting | GitHub Pages | 0 € |
| Multiplayer | [Trystero](https://github.com/dmotz/trystero) — WebRTC peer-to-peer; i relay Nostr pubblici servono solo a far incontrare i browser | 0 €, nessun server né account |

Tutto è in un unico file: `index.html`. Nessuna build, nessuna dipendenza da installare.

## Comandi

- **Computer:** WASD o frecce per camminare, trascina per ruotare la visuale, clicca un portale o un punto del pavimento per andarci.
- **Telefono:** joystick in basso a sinistra, tocca un portale per andarci, trascina per ruotare.
- In alto a destra si sceglie il colore dell'avatar (resta salvato nel browser).

Se nessun altro è online compaiono 4 visitatori dimostrativi, che spariscono appena entra una persona vera.

## Aggiungere o modificare un'app

In `index.html` modifica l'array `APPS`:

```js
{n:'NOME', t:'Categoria', d:'Descrizione breve.', u:'https://indirizzo-app'}
```

Con `u:''` il portale diventa ambra e mostra "In arrivo" (es. Officina 3D).

## Privacy

- **Nessuna connessione senza consenso.** All'apertura il visitatore è invisibile: la libreria multiplayer non viene nemmeno scaricata. Si entra nella piazza condivisa solo premendo *Mostrati agli altri* e poi *Entra*, dopo un avviso chiaro. Con *Esci* si torna invisibili.
- **Dati condivisi:** solo posizione, rotazione e colore dell'avatar, con un codice casuale che cambia a ogni visita. Nessun nome, nessun cookie, nessun dato salvato su server.
- **Indirizzo IP:** il collegamento diretto WebRTC rende l'IP visibile agli altri visitatori connessi e ai relay Nostr pubblici usati per far incontrare i browser. L'avviso lo dice esplicitamente.
- Nel browser resta salvato solo il colore scelto per l'avatar (`localStorage`, uso tecnico).
- Per non esporre l'IP tra visitatori serve un server intermedio (es. Supabase Realtime, piano gratuito, regione UE): i visitatori parlano solo con il server.

## Multiplayer: come funziona e limiti

- Stanza unica `piazza`, appId `pezzalihub-hub3d-v1`. Ogni browser invia la propria posizione ~10 volte al secondo solo quando si muove (più un battito ogni secondo).
- È una rete a maglia: ogni visitatore è collegato direttamente agli altri. Funziona bene fino a qualche decina di persone insieme; oltre conviene dividere in più stanze o passare a Supabase Realtime (piano gratuito).
- Su alcune reti aziendali molto chiuse WebRTC può essere bloccato: l'hub funziona comunque, solo senza vedere gli altri.

## Dominio personalizzato (opzionale)

Per usare ad esempio `hub3d.pezzalihub.app`:

1. Nel DNS di `pezzalihub.app` aggiungi un record **CNAME** `hub3d` → `pezzaliapp.github.io`.
2. Nella repo: Settings → Pages → Custom domain → `hub3d.pezzalihub.app`, poi spunta *Enforce HTTPS*.

## Prossimi passi possibili

- Stanza **Officina 3D** per la formazione: macchine da officina esplorabili, procedure di taratura guidate.
- Nome visitatore personalizzabile e chat rapida.
- Installazione come PWA.
