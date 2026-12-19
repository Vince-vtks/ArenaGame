# Collaudo · Iron Rebellion Carnage Edition 1.0

## Esito della build

L'esportazione Windows x64 di Godot 4.4.1 Standard si è conclusa con codice zero. L'eseguibile avviato in modalità grafica ha raggiunto il [menu principale](Verifica-Carnage/menu.png). Lo ZIP estratto in un'altra cartella ha superato nuovamente tutti i [975 controlli](Verifica-Carnage/package.log) in modalità senza finestra. I cinque file del pacchetto coincidono con quelli collaudati.

**SHA-256** di IronRebellion-Carnage-Windows.zip

`921eb0d87526ecdf4c29b3e3486abb35bd9c0cfed0ff08de07f3d501d7e429c9`

### Scelte di combattimento

- Il costo di un'esecuzione varia da 1 a 2 unità. Tre unità massime e due iniziali. Ricarica graduata tramite tecniche, parry perfetti, scorte e arene. I boss non dipendono dal carburante.
- La sequenza dura da 47 a 64 passi per un'esecuzione, inclusi cinque passi di arresto. Un attacco di apertura ne occupa 26. Il mondo e le minacce si fermano durante la sequenza, mentre avanzano animazione ed effetti. Il protagonista torna alla posizione logica di partenza. Il comando non consente di attraversare un ostacolo o saltare una fase di un boss.
- Le sei varianti usano pose differenti e una fase di separazione graduale fra il 60% e il 75% del gesto. Volanti e pesanti hanno una tecnica specifica. Le altre scelte dipendono anche da direzione, stordimento, parry, distanza e gesto precedente. In allenamento si può forzare la variante.
- La spada conserva le 29 tecniche della 6.0. Il taglio varia con direzione e mossa. Il pompa mantiene i nove pallini e le soglie della 6.0. Per ciascun bersaglio si conserva l'identificatore della scarica, si sommano gli impatti tramite la salute residua e si emette una sola distruzione letale. La distanza del pallino letale determina la rottura a bruciapelo. La Revolver lascia un corpo intero e conserva l'immunità temporanea alla paralisi.
- Sui boss la seconda serie di pose entra sotto il 50% della salute. Il collasso separa otto frammenti con traiettorie diverse per Mastice, Nautilo e Sovrano. Il Reggente nella Guglia resta un mini-boss.
- La lente usa sei zone laterali, con durata variabile da 106 a 202 passi. L'intensità cala vicino all'eroe e durante gli agganci. Le esecuzioni attivano sempre la lente se abilitata. Gli eventi ordinari rispettano un intervallo di 54 passi. I residui non hanno collisioni di combattimento.
- Le tre mappe orizzontali e la Guglia rimangono a 480 × 270. Il nome applicazione separa il profilo locale dagli originali. La musica e i cinque file della distribuzione classica sono stati confrontati con le copie 6.0 e risultano invariati.

## Test funzionali e grafici

Il [registro dei casi](Verifica-Carnage/checks.log) riporta 975 verifiche superate, zero fallimenti. Sono inclusi i controlli preesistenti di input, movimento, armi, salve, collisioni, piattaforme, transizioni e missioni. Le nuove prove coprono le 80 combinazioni di dieci creature, quattro difficoltà e due armi con un bersaglio vulnerabile, 70 tagli, dieci esplosioni, stati di carburante, preferenza del bersaglio, parry, paralisi, distanze del pompa, ripresa dei comandi e supporto mobile. Sono stati provati i quattro profili grafici con serializzazione locale.

La [verifica delle pose](Verifica-Carnage/showcase.log) ha rilevato tutte le 144 pose della motosega nel percorso di disegno. La [prova delle tecniche originali](Verifica-Carnage/reel.log) ha registrato 116 sequenze e 868 fotogrammi attivi senza errori. Le immagini delle dieci creature e dei boss sono state prodotte in condizioni controllate. La [galleria](Verifica-Carnage/Galleria.html) distingue le prove dalla [partita con controller simulato](Verifica-Carnage/gameplay.log). Non tutti gli sprite sono stati valutati individualmente a occhio.

## Campagne

Sono terminate con vittoria tutte le 16 simulazioni della [matrice](Verifica-Carnage/campaigns.csv) e la partita aggiuntiva con rendering e pad simulato. Ogni riga descrive una partita automatica che include i settori affrontati di nuovo dopo un Game Over. I colpi subiti contano gli impatti, indipendentemente dal danno di ciascuno.

| Arma | Difficoltà | Passi con motosega | Esecuzioni | Impatti | Ripartenze | Passi senza | Impatti senza | Ripartenze senza |
|---|---|---:|---:|---:|---:|---:|---:|---:|
| Pompa | Facile | 33047 | 38 | 35 | 0 | 31969 | 39 | 0 |
| Pompa | Normale | 33382 | 37 | 41 | 0 | 32050 | 44 | 1 |
| Pompa | Difficile | 32865 | 33 | 46 | 1 | 33538 | 54 | 2 |
| Pompa | Incubo | 36124 | 40 | 66 | 5 | 32985 | 48 | 3 |
| Revolver | Facile | 33284 | 39 | 33 | 0 | 33177 | 38 | 0 |
| Revolver | Normale | 33441 | 36 | 41 | 1 | 32271 | 52 | 1 |
| Revolver | Difficile | 34332 | 40 | 49 | 1 | 33891 | 56 | 2 |
| Revolver | Incubo | 39275 | 40 | 75 | 6 | 34941 | 65 | 5 |

La prova Normale con pompa ha registrato 129 eliminazioni di lama, 17 col pompa e 37 esecuzioni. Il pilota usa la motosega a opportunità ravvicinate e legge gli stati dei nemici. In Incubo ha subito più colpi con entrambe le armi nelle partite con motosega disponibile. Va verificato con giocatori umani quanto dipenda dalle scelte del pilota, dal momento del rientro e dalle ripartenze. Queste singole esecuzioni non dimostrano l'equilibrio per ogni stile di gioco.

## Prestazioni

PC Windows con GeForce RTX 5070 e OpenGL 3.3, obiettivo 60 FPS. Per la Guglia in Normale con Revolver il dato storico della 6.0 e il [nuovo campione](Verifica-Carnage/performance.log) sono entrambi 1.194 fotogrammi in 19,874 secondi, circa 60 FPS. Il limite di fotogrammi e la durata del campione non consentono di stimare il margine residuo della GPU. La 6.0 non includeva un test equivalente al nuovo scenario estremo.

Lo [stress test](Verifica-Carnage/stress.log) usa il fondale e le pedane della Guglia, venti bersagli animati ripristinati a intervalli, undici esecuzioni e raffiche artificiali di sangue, corpi ed esplosioni. È una prova di carico degli effetti. Le campagne separate esercitano l'intelligenza artificiale.

| Misura su 1.200 intervalli | Media | 99° percentile | Massimo |
|---|---:|---:|---:|
| Tempo del fotogramma | 16,666 ms | 17,246 ms | 19,831 ms |
| Tra segnali pre e post disegno di Godot | 0,935 ms | 1,279 ms | 1,680 ms |

Media dello stress pari a 59,95 FPS. L'intervallo tra i segnali del motore misura la fase di invio al rendering e non il tempo GPU isolato. I massimi registrati per categoria raggiungono i limiti di 460 particelle, 64 parti, 126 macchie e 6 zone sulla lente. I tre pool di oggetti si sono assestati a 650 elementi, con 118.841 riusi e pulizia finale verificata. La cache delle maschere ha raggiunto 76 elementi su un massimo di 192.

Nel primo test eseguito dall'editor il massimo era 37,639 ms. Sono state sostituite le copie integrali degli atlanti CPU con maschere a un bit. Il secondo test è sulla build di rilascio, perciò la differenza non è attribuibile alla sola ottimizzazione.

La build di rilascio restituisce zero per il contatore interno di memoria statica. I campioni esterni del processo Windows, circa uno ogni 250 ms, sono nei CSV [stress](Verifica-Carnage/stress-memory.csv) e [Guglia](Verifica-Carnage/performance-memory.csv). Sotto stress il picco di memoria residente registrato da Windows è 401,86 MiB. La memoria residente finale è 323,83 MiB. I byte privati raggiungono 823,56 MiB durante il caricamento e si stabilizzano a 578,25 MiB. Nella Guglia la memoria residente raggiunge 401,92 MiB e termina a circa 327 MiB. Non si osserva crescita continua nei campioni finali. Un test di circa venti secondi non esclude perdite in sessioni molto lunghe.

## Limiti

I controlli e le campagne sono automatizzati. Il sistema ha rilevato un controller Xbox. Restano da provare manualmente la vibrazione, il collegamento fisico dei controller, la percezione del ritmo e la qualità del mix sonoro sotto pressione. Non sono stati verificati Windows 10, altre GPU o una sessione con la scheda di rete disabilitata. L'avvio usa i file della distribuzione locale. Gli effetti di rottura sono sagome precalcolate per famiglia e tipo di attacco. La fisica dei frammenti è semplificata e non simula un corpo articolato.

Nessuna operazione Git o pubblicazione online eseguita.
