# Iron Rebellion 6.0 · Guglia Volta

Per giocare, scarica `IronRebellion-Windows.zip` dalla [pagina Releases](https://github.com/Vince-vtks/ArenaGame/releases). Gli archivi automatici *Source code* contengono il progetto per sviluppatori.

Estrai tutta la cartella Build dall'archivio Windows e apri IronRebellion.exe. Il file IronRebellion.pck della stessa versione deve rimanere accanto all'eseguibile. Non servono installazione, connessione o terminale.

**Inizia → Missione → Difficoltà → Arma.** Conferma l'arma per avviare la partita. Puoi scegliere la campagna completa o una singola missione. Esc, B o Cerchio riportano al passaggio precedente. In Allenamento la voce Arma permette di cambiare equipaggiamento e ripristina lo scenario.

- [Comandi e guida di gioco](Build/LEGGIMI.txt)
- [29 tecniche, risorse e finestre difensive](Build/MOSSE.md)
- [Registro di sviluppo](Registro-6.md)
- [Catture di gioco](Verifica/)

Nella cartella di lavoro originale, Versione-5 conserva gli ZIP Windows e Sorgenti e il collaudo della release precedente. Per tornare alla 5.0 estrai il suo archivio Windows in un'altra cartella. I file locali profilo.cfg e comandi5.cfg restano condivisi. L'archivio della 5.0 conserva il programma e il progetto, non una copia delle preferenze personali.

## Missioni e pedane

| Missione | Scontri e percorsi |
|---|---|
| Porto di Ruggine | Primo incontro con le pedane mobili e la scomparsa ciclica. Boss Mastice. |
| Passo Boreale | Ascensori verticali, griglie elettriche e salve a intervalli. Boss Nautilo. |
| Cittadella Zero | Passerelle alternate, trasporto diagonale e più tiratori. Boss Sovrano. |
| Guglia Volta | Sei piani, dodici ondate, due balconate di tiro e corsie centrali mobili. Il Reggente e un'Arpia difendono la sommità. |

La [Guglia](Verifica/piano5.png) si sviluppa su 1.040 pixel di dislivello fra la prima e l'ultima base. Presa, Induzione, Relè, Turbine, Dinamo e Corona hanno disposizioni diverse. Dopo le due ondate si apre la via al [piano superiore](Verifica/rise.png). La camera segue il soldato lungo l'asse verticale. Ogni piano raggiunto diventa un pavimento solido e un punto di ripresa. Questo evita di dover ripetere l'intera salita dopo una caduta. L'ultimo incontro usa una combinazione di nemici esistenti.

- Le **pedane viola** si smaterializzano al termine della barra bianca. I segmenti tratteggiati indicano assenza di collisione. La ricomparsa sotto il soldato richiede un attraversamento dall'alto per atterrare.
- Gli **ascensori azzurri** seguono un percorso orizzontale, verticale o diagonale. Lo spostamento del supporto viene applicato prima del movimento volontario. Un salto stacca il soldato. Durante lo scatto la traiettoria dipende dalla direzione scelta.
- Le **griglie gialle** mostrano scariche arancioni durante la fase pericolosa. La corrente riduce al 64% la velocità orizzontale desiderata a piedi. Ho scelto il rallentamento per lasciare disponibili sia il salto sia la schivata senza sommare danni periodici al fuoco nemico.
- Preavviso delle pedane di 31 passi. Nei tre livelli orizzontali il periodo è 198 passi, con 132 passi di solidità o sicurezza. Nella Guglia i periodi variano fra 146 e 216 passi. Durata, fase, intervallo sicuro e vettore di trasporto si configurano per pedana.

Lo scatto verticale supera le piattaforme attraversabili anche negli ultimi passi. In campo libero conserva 11 passi, 78,2 pixel di corsa e la stessa curva di velocità della 5.0. Restano validi pavimenti, soffitto e limiti laterali. Su una base solida il comando verso il basso mantiene la schivata orizzontale della versione precedente.

## Bilanciamento rispetto alla 5.0

Un passo di simulazione equivale a 1/60 s. I valori ordinati per difficoltà seguono sempre Facile, Normale, Difficile e Incubo.

| Parametro | 5.0 | 6.0 |
|---|---|---|
| Cecchino | Inseguimento fino al danno istantaneo | Punto e direzione fissi al segnale, proiettile fisico |
| Tempo tra fissaggio e sparo | 0 | 29 / 25 / 22 / 18 passi, circa 483 / 417 / 367 / 300 ms |
| Pompa | 7 pallini, 1,05 danni massimi per pallino | 9 pallini, 1,65 danni massimi per pallino |
| Semidispersione | 0,33 rad | 0,288 rad |
| Velocità dei pallini | 11 px per passo | 12 px per passo |
| Intervallo minimo fra colpi | 34 passi | 29 passi |
| Rinculo iniziale / spinta sui bersagli vulnerabili | 4,6 / 1,8 | 5,3 / 3,2 |
| Stordimento ravvicinato del pompa | 29 passi | 34 passi |
| Revolver | Assente | 3,25 danni, 16 px per passo, 18 passi di volo, 52 tra due tiri |
| Munizioni | 6 caricate, 0 in riserva, fino a 6 di scorta | Invariate per entrambe le armi |
| Parry / invulnerabilità scatto / riuso | 14-11-9-7 / 9-7-6-5 / 38-46-49-52 | Invariati |

**Cecchini.** Il cambiamento del mirino e il doppio scatto metallico comunicano la chiusura dell'aggancio. [Prima dello sparo](Verifica/sync.png) il tratteggio mostra la linea fissa. [In volo](Verifica/salvo.png) ogni colpo verifica il segmento percorso rispetto al movimento del soldato. Questo evita che un proiettile veloce salti la zona di collisione. Il bersaglio acquisito viene raggiunto in circa quattro passi, con una velocità minima di 24 px per passo. I tiri di gruppo partono insieme. Anche in Incubo una schivata completa dura meno del preavviso. Si può uscire di lato, saltare fuori traiettoria o coprire il passaggio con l'invulnerabilità. Una schivata anticipata lungo la linea può fallire. Il parry non respinge i colpi.

**Armi.** Il pompa concentra il danno vicino al bersaglio. I danni per pallino per distanze di volo inferiori a 43, 67, 81 e 112 pixel sono rispettivamente 1,65, 1,12, 0,52 e 0,12. Oltre questi intervalli il danno è zero. La 5.0 usava 1,05, 0,61, 0,22 e 0,05 con soglie 40, 65, 90 e 114. La distanza di volo parte dalla canna. La distanza fra i personaggi comprende anche l'ingombro del bersaglio.

| Distanza dal centro di Furia | 26 px | 54 px | 79 px | 110 px | 147 px |
|---|---:|---:|---:|---:|---:|
| Danno totale 5.0 | 7,35 | 6,30 | 3,05 | 0,37 | 0 |
| Danno totale 6.0 | 14,85 | 14,85 | 7,84 | 0,72 | 0 |

La [Revolver](Verifica/weapon.png) offre precisione a media distanza, una [scarica azzurra](Verifica/shock.png) e una breve finestra per avvicinarsi. Il timer della paralisi non si rinnova con un secondo colpo. Dopo il recupero seguono 104 passi di immunità, mostrati da una barra viola. La corazza frontale di Bastione assorbe il 60% del danno se non è stordito. I cecchini già agganciati conservano lo sparo. I tre boss subiscono solo il danno. Il colpo a segno apre Trazione per 24 passi con la Revolver e 22 col pompa.

| Bersaglio | Razor | Furia | Iride | Bastione | Arpia | Sisma | Reggente | Ago | Triade | Prisma |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Paralisi in passi | 76 | 68 | 76 | 45 | 65 | 41 | 24 | 52 | 48 | 42 |

### Danni e collisioni

Nella 5.0 ogni attacco infliggeva 1 punto e i proiettili ordinari verificavano solo la posizione finale con 2 pixel di margine. Ora la dimensione del nucleo visibile segue il margine di collisione. Aloni e scie sono decorativi.

| Attacco | Danno per difficoltà | Margine del proiettile in pixel |
|---|---|---|
| Dardo, ventaglio e raffica ordinaria | 1 / 1 / 1 / 1 | 2 / 3 / 4 / 5 |
| Mortaio | 1 / 1 / 2 / 2 | 3 / 4 / 5 / 6 |
| Sega di ritorno | 1 / 1 / 1 / 2 | 4 / 5 / 6 / 7 |
| Onde e fuoco incrociato | 1 / 1 / 1 / 2 | 3 / 4 / 5 / 6 |
| Cecchino | 1 / 2 / 2 / 3 | 3 / 4 / 5 / 5 |
| Carica, balzo offensivo e muro | 1 / 1 / 2 / 2 | — |
| Scudo, picchiata e contatto con boss | 1 / 1 / 1 / 2 | — |
| Sisma e schianto | 1 / 2 / 2 / 3 | — |
| Colpo ritardato | 1 / 2 / 2 / 2 | — |

Gli altri attacchi corpo a corpo mantengono il danno base. Le finestre difensive originali e i 7 punti salute lasciano margine per recuperare dopo un errore.

## Collaudo della release Windows

Esportazione Godot 4.4.1 Standard x64. I 20 processi di prova della build finale sono terminati con codice zero. I log restano locali e si possono rigenerare con lo script di collaudo. Il collaudo ha usato il gioco esportato, un profilo temporaneo, Windows sul PC locale, GeForce RTX 5070 e OpenGL 3.3. La prova grafica della campagna ha usato il pompa a difficoltà Normale. Le altre campagne hanno usato la simulazione senza finestra.

| Campagna | Passi | Colpi ricevuti | Ripartenze dal settore | Eliminazioni lama | Eliminazioni arma secondaria | Paralisi |
|---|---:|---:|---:|---:|---:|---:|
| Pompa · Facile | 31999 | 37 | 0 | 170 | 16 | — |
| Pompa · Normale | 31876 | 47 | 1 | 158 | 18 | — |
| Pompa · Difficile | 33329 | 62 | 2 | 165 | 27 | — |
| Pompa · Incubo | 35067 | 54 | 4 | 192 | 17 | — |
| Revolver · Facile | 32431 | 35 | 0 | 186 | 4 | 16 |
| Revolver · Normale | 32749 | 54 | 1 | 172 | 7 | 19 |
| Revolver · Difficile | 32905 | 46 | 1 | 188 | 6 | 20 |
| Revolver · Incubo | 36669 | 66 | 5 | 200 | 6 | 33 |
| Controller simulato · Normale | 32094 | 49 | 1 | 158 | 18 | — |
| Senza spari né impulso · Normale | 34203 | 49 | 1 | 188 | 0 | — |

Tutte e dieci le campagne sono arrivate alla vittoria. Le quattro missioni singole con la Revolver in Normale sono terminate rispettivamente in 6.722, 9.244, 11.819 e 4.462 passi. Nella prova del solo fucile il pilota ha esaurito sei colpi con cinque eliminazioni in 3.600 passi nel primo settore. In Normale la lama ha ottenuto 158 delle 176 eliminazioni attribuite alle due armi. I conteggi per arma escludono boss e altre cause e comprendono eventuali nemici riaffrontati.

- 752 controlli superati senza fallimenti. Coprono anche tutte le 40 combinazioni di avvio, ritorno tra i menu, sei punti di ripresa, cinque famiglie di proiettili nelle quattro difficoltà, immunità, uscita verticale dalle linee di tiro, salve, collisioni ad alta velocità e spostamento simultaneo di soldato e proiettile.
- Prova con tre tiratori simultanei in tutte le difficoltà. Distanza minima osservata fra salve di 86, 84, 80 e 76 passi. In ciascun caso il riuso dello scatto era disponibile prima della salva successiva.
- Le prove delle pedane comprendono 365 passi su ogni tipo di traiettoria, attacco da un supporto mobile, distacco al salto, attraversamento in aria all'ultimo passo dello scatto, scomparsa e ricomparsa, avviso e rallentamento della griglia. Il pilota controlla anche i limiti della Guglia durante la partita.
- Riproduzione di 116 sequenze di lama e 868 fotogrammi attivi, zero fallimenti. La galleria usa scenari controllati. Le immagini piano0–piano5, rise e sync provengono dalla campagna.
- Prestazioni nella Guglia con Revolver di 1.194 fotogrammi in 19,874 secondi, circa 60 FPS. Il gioco limita la frequenza a 60. Il dato è una media su un singolo tratto. Le prove accelerate non misurano il frame rate reale.

Durante il collaudo sono stati corretti il danno residuo del pompa oltre la portata voluta, il limite laterale durante l'apertura del piano successivo, una sovrapposizione nel riquadro di ricarica e una risorsa audio trattenuta in uscita dalla prova delle pose. Nessun errore o avviso rilevato nei log della build finale.

### Limiti

Il pilota automatico legge lo stato degli avversari. I risultati di una singola partita per combinazione non dimostrano un equilibrio universale o una progressione monotona del numero di impatti. Le prove di collisione coprono casi campione. Manca una valutazione umana della difficoltà e del feedback sonoro. L'avvio ha rilevato un controller Xbox. Pulsanti, menu e partita con pad sono stati verificati via software. Restano da verificare fisicamente vibrazione, ergonomia, collegamento a caldo e hardware PlayStation. Windows 10 e altre GPU non sono stati provati. Il gioco usa file locali. Durante il collaudo la rete non è stata disabilitata.

## File e ricostruzione

| Percorso | Intervento |
|---|---|
| Source/game.gd | Modificato. Flusso di avvio, camera, movimento, armi, tiratori, danni, HUD, allenamento e test. |
| Source/balance.gd | Nuovo. Parametri delle armi e dei danni, margini per difficoltà e verifica continua del contatto. |
| Source/decks.gd | Nuovo. Gestione delle pedane, supporto, movimento, collisioni, avvisi e disegno. |
| Source/spire.gd | Nuovo. Geometria, avanzamento, camera, assegnazione dei nemici e scenario della Guglia. |
| Studio/arsenal.py | Nuovo. Genera l'atlante di 102 pose di mira e rinculo e 9 pose di ricarica, il reattore e tre effetti meccanici. |
| Source/art | Nuovi cylinder.png, reactor.png, arc.wav, bore.wav e latch.wav, con relativi file di importazione. I tre nuovi script GDScript hanno file UID. |
| Studio/validate.ps1 | Nuovo. Avvio delle verifiche sull'eseguibile esportato e raccolta dei log. |
| Build | Eseguibile e PCK riesportati, manuali aggiornati. Licenze del motore incluse. |
| README.md, Registro-6.md, Verifica | Rapporto, registro persistente, catture e log della release. |

Il confronto con la 5.0 conferma che gli altri file sorgente e gli asset preesistenti sono invariati, inclusi risoluzione, comandi, dati delle tecniche e musica.

Importa Source/project.godot con Godot 4.4.1 Standard e premi F5. Per il solo avvio del progetto basta l'editor. Per usare i comandi di esportazione sotto, crea la cartella locale `.tools` nella radice del repository, estrai al suo interno Godot 4.4.1 Standard per Windows con il relativo eseguibile console e copia `windows_release_x86_64.exe` dai template ufficiali della stessa versione. Gli asset sono pronti. Per rigenerare solo quelli di questa versione usa Python 3.11 con Pillow 13 ed esegui python Studio/arsenal.py dalla radice. Per esportare e collaudare da PowerShell nella cartella estratta esegui

```powershell
& .tools/Godot_v4.4.1-stable_win64_console.exe --headless --path Source --import
& .tools/Godot_v4.4.1-stable_win64_console.exe --headless --path Source --export-release "Windows Desktop"
& .\Studio\validate.ps1
& .\Studio\validate.ps1 -Graphics
```

Le prove riscrivono i log omonimi sotto Verifica. Le nuove catture vengono create accanto all'EXE. Il repository include solo le catture citate in questa guida. Per ripetere una singola missione con il pilota usa gli argomenti dopo il separatore del motore.

```powershell
& .\Build\IronRebellion.exe --headless --fixed-fps 60 --quit-after 60000 -- --collaudo --mission3 --level1 --arc
```

Gli indici di missione e difficoltà vanno da 0 a 3. Ometti --mission3 per la campagna completa e --arc per il fucile.
