# Iron Rebellion · Carnage Edition 1.0

Edizione alternativa di Iron Rebellion 6.0 per Windows x64. Contiene violenza grafica in pixel art. Nel menu **Impostazioni → Splatter** puoi ridurre o disattivare sangue, schizzi e smembramenti. Il profilo iniziale è Carnage.

Questo branch contiene la prova delle modifiche a motosega e schizzi. Per giocare a questa revisione importa **Source/project.godot** con Godot 4.4.1 Standard e premi F5. Lo ZIP della Carnage Edition 1.0 rimane quello originale.

- [Comandi e avvio](Build/CARNAGE-LEGGIMI.txt)
- [Manuale delle 30 tecniche](Build/CARNAGE-MOSSE.md)
- [Registro e test della revisione](Registro-Motosega.md)
- [Rapporto di collaudo della versione 1.0](Rapporto-Carnage.md)
- [Registro di sviluppo](Registro-Carnage.md)
- [Galleria delle catture, inclusa nei sorgenti](Verifica-Carnage/Galleria.html)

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

L'archivio sorgenti locale include l'editor Godot 4.4.1, l'eseguibile console e il template Windows x64 nella cartella .tools. In una copia senza questi strumenti installali nella stessa cartella, compreso il template windows_release_x86_64.exe. Da PowerShell nella radice del progetto esegui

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

Usa lo ZIP Windows Carnage per i giocatori. L'archivio locale Sorgenti include editor, codice, asset, manuali e verifiche. La cartella Build locale può contenere anche gli eseguibili della 6.0, esclusi dal pacchetto Carnage. Per tornare alla versione classica usa la relativa coppia EXE e PCK o il suo archivio originale.
