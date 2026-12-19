# Iron Rebellion · Carnage Develop 1.1.0-D2

Edizione alternativa di Iron Rebellion 6.0 per Windows x64. Contiene violenza grafica in pixel art. Nel menu **Impostazioni → Splatter** puoi ridurre o disattivare sangue, schizzi e smembramenti. Il profilo iniziale è Carnage.

Scarica lo [ZIP Windows della pre-release Develop](https://github.com/Vince-vtks/ArenaGame/releases/download/carnage-v1.1.0-develop.2/IronRebellion-Carnage-Develop-D2-Windows.zip) e decomprimilo in una cartella separata. Apri **Build/IronRebellion-Carnage.exe** lasciando accanto il PCK. Il menu identifica la versione con **DEVELOP 1.1.0-D2**. I comandi e i record di Develop usano file distinti dalla stabile. Per avviare i sorgenti importa **Source/project.godot** in Godot 4.4.1 Standard e premi F5.

In **Impossibile** combatti con le stesse regole di Incubo e una sola vita. Al primo Game Over ricominci dall’inizio. Con il pompa ogni scorta dà fino a sei cartucce, per un massimo di 6 nel caricatore e 12 in riserva. La Revolver mantiene il limite di 6 + 6.

- [Comandi e avvio](Build/CARNAGE-LEGGIMI.txt)
- [Manuale delle 30 tecniche](Build/CARNAGE-MOSSE.md)
- [Registro di Carnage Develop](Registro-Develop.md)
- [Registro e test della revisione](Registro-Motosega.md)
- [Rapporto di collaudo della versione 1.0](Rapporto-Carnage.md)
- [Registro di sviluppo](Registro-Carnage.md)
- [Galleria delle catture, inclusa nei sorgenti](Verifica-Carnage/Galleria.html)

## Sequenza di morte

Quando perdi una vita, l’armatura esplode e compare **DIED**. La sequenza dura 0,9 secondi prima del rientro e 1,3 prima del Game Over. In **Impostazioni → Splatter** puoi intervenire separatamente su sangue, colature sullo schermo, frammenti e scossa della telecamera.

**Source/death_sequence.gd** coordina le fasi. **Source/death_letters.gd** contiene i profili originali delle lettere e le parti dell’armatura. Il test grafico salva i fotogrammi chiave. Con gli argomenti di gioco `--carnage-gallery --death-frames` salva tutti i fotogrammi di entrambe le transizioni.

## Una prima prova

Scegli **Allenamento**, poi **Bersaglio**. Dopo Mobilità trovi sei esercizi dedicati alla motosega. Avvia la prova e premi **V** oppure **croce direzionale sinistra**. Con **T** o croce direzionale su ripristini sala, carburante, salute e munizioni. Il comando **G** o croce direzionale giù mostra collisioni, risorse, tempi e quantità degli effetti.

Inizi con tre cariche. Premi V davanti a una creatura comune per eliminarla con una carica. Contro Bastione, Sisma e Reggente la striscia dorata indica quando puoi eseguire il taglio finale. Anche su un bersaglio resistente ogni uso consuma una sola carica.

Dopo il primo taglio, colpisci con la spada, il pompa o la Revolver. Il simbolo accanto a MOTOSEGA si riempie dal basso. Una scarica del pompa vale una volta anche se colpisci con tutti e nove i pallini.

## Sorgenti e contenuti

- **Source/game.gd** integra gli eventi di contatto, le reazioni alle armi, l'animazione dei boss, l'interfaccia, il menu Splatter, la sala e gli effetti audio. **Source/controls.gd** contiene la nuova azione rimappabile e la vibrazione della motosega. **Source/spire.gd** gestisce le ondate della Guglia senza ricariche automatiche.
- **Source/blood.gd** gestisce la fisica dei residui, le macchie, la lente e le maschere di sporco. **Source/fragments.gd** contiene gli ingombri e i punti di ancoraggio generati. **Source/chainsaw.gd** gestisce la selezione del bersaglio, il consumo, la sequenza, la ripresa degli input e la protezione.
- **Source/art** include gli atlanti brood, wounds, aberrations, saw, remains, spill, lens e masthead, oltre a 26 nuovi effetti sonori. La musica della 6.0 è invariata. I crediti sono nel manuale di avvio.
- **Studio/rig.py** estende il rig dell'armatura. **Studio/brood.py**, **aberrations.py**, **splashes.py**, **saw.py**, **masthead.py** e **foley.py** generano le nuove risorse. Gli asset sono già pronti. Per rigenerarli esegui i sei script dalla radice in quest'ordine con Python 3.11, Pillow 13 e NumPy 2.4.6.
- **Source/project.godot** usa il nome applicazione Iron Rebellion Carnage Edition. Salvataggi e comandi restano in una cartella distinta da quella classica. Il preset in **Source/export_presets.cfg** produce l'EXE e il PCK Carnage.
- **Source/carnage_checks.gd** e **Studio/validate_carnage.ps1** sono le prove dell'edizione. Lo script validate.ps1 originario si riferisce alla build classica. Le cartelle Verifica-Carnage e Build qui citate sono locali e incluse secondo il tipo di pacchetto.

## Ricostruzione e prove

Per ricostruire il progetto installa l'editor Godot 4.4.1, l'eseguibile console e il template Windows x64 **windows_release_x86_64.exe** nella cartella .tools. Da PowerShell nella radice del progetto esegui

```powershell
& .tools/Godot_v4.4.1-stable_win64_console.exe --headless --path Source --import
& .tools/Godot_v4.4.1-stable_win64_console.exe --headless --path Source --export-release "Windows Desktop"
& .\Studio\validate_carnage.ps1
& .\Studio\validate_carnage.ps1 -Campaigns
& .\Studio\validate_carnage.ps1 -Graphics
& .\Studio\validate_carnage.ps1 -Bench
```

Le prove scrivono i log e i CSV in Verifica-Carnage. La modalità grafica scrive le immagini accanto all'EXE. Nella consegna sono state raccolte in Verifica-Carnage. Studio/gallery_carnage.py costruisce l'indice HTML dalle immagini in questa cartella.

## Distribuzione

La pre-release usa il branch **feature/carnage-chainsaw-splatter**. Le versioni stabili restano su **main** (v6.0.0) e **carnage-edition** (carnage-v1.0.0). I due archivi Carnage usano gli stessi nomi per EXE e PCK. Tienili in cartelle separate.
