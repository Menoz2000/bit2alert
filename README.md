# Dal bit all'alert

**Reti, protocolli e sicurezza per l'analista SOC.**

**[Scarica il PDF](bit2alert.pdf)**

Una guida che segue un pacchetto dal cavo fino all'alert di un SOC: fondamenti di rete, DHCP e DNS smontati fino al singolo byte, certificati e TLS, attacchi e rilevamento, un laboratorio pratico e 36 esercizi con soluzione.

## Contenuti

| Parte | Moduli | Argomenti |
| --- | --- | --- |
| I. Fondamenti di rete | 0 | Modelli a livelli, Ethernet, IPv4, subnetting, routing, ARP, ICMP, IPv6, NAT, porte, UDP, TCP, firewall, VPN, HTTP |
| II. DHCP | 1–4 | Attori, scambio DORA, formato del messaggio, lease, relay, DHCPv6 |
| III. DNS | 5–10 | Spazio dei nomi, risoluzione, messaggio, record e zone, posta, cache, DNSSEC, DNS cifrato |
| IV. Fiducia | 11 | Certificati X.509, catena di fiducia, ACME, revoca, Certificate Transparency, TLS 1.3, PKI aziendali |
| V. Sintesi e sicurezza | 12–13 | Dal cavo alla pagina web; attacchi a DHCP e DNS, log, indagini |
| VI. Pratica | 14 | Laboratorio ed esercizi con soluzione |
| Appendici | A–C | Glossario, materiale di approfondimento, RFC |

## Struttura del progetto

```
main.tex                  documento principale: parti, capitoli, appendici
impostazioni/
  pacchetti.tex           pacchetti usati
  stile.tex               caratteri, colori, intestazioni, codice, tabelle
  comandi.tex             comandi per i rimandi interni
  a-capo.lua              a capo automatico dentro percorsi e nomi lunghi
frontmatter/              frontespizio e introduzione
contenuti/
  parte1-fondamenti/      modulo 0, una sottocartella con un file per sezione
  parte2-dhcp/            moduli 1-4
  parte3-dns/             moduli 5-10
  parte4-fiducia/         modulo 11, un file per sezione
  parte5-sintesi-e-sicurezza/
  parte6-pratica/         laboratorio ed esercizi
appendici/                glossario, materiale di approfondimento, RFC
figure/                   diagrammi
```

## Compilazione

Serve una distribuzione TeX recente (TeX Live 2023 o successiva) con LuaLaTeX e `latexmk`. I caratteri usati (TeX Gyre Pagella, TeX Gyre Heros, DejaVu Sans Mono) sono inclusi in TeX Live.

```sh
latexmk        # oppure: make
latexmk -C     # oppure: make clean
```

Il risultato è `bit2alert.pdf`, lo stesso PDF pubblicato nel repository. Per lavorare su un solo capitolo, si può attivare `\includeonly{...}` in `main.tex`.

## Convenzioni

- Un file per capitolo; i moduli più lunghi (0 e 11) hanno una sottocartella con un file per sezione.
- Etichette: `mod:` per i moduli, `sec:` per le sezioni, `sub:` per le sottosezioni, `fig:` per le figure, `app:` per le appendici.
- I rimandi numerici usano `\secref{destinazione}{sezione}` e `\modref{destinazione}{modulo}`: i numeri sono calcolati da LaTeX e restano corretti anche spostando capitoli o sezioni.
- Domini e indirizzi degli esempi sono quelli riservati alla documentazione (example.com, 192.0.2.0/24, 198.51.100.0/24, 203.0.113.0/24, 2001:db8::/32).
