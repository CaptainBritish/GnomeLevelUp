local _, ns = ...
local RegisterLocaleBuilder = ns.RegisterLocaleBuilder

-- itIT: Italiano. English UI strings are the keys; keep format arguments unchanged.
-- Every new UI string needs an entry here and in the other non-English files.

RegisterLocaleBuilder("itIT", function() return {
    ["Reset tab"] = "Reimposta scheda",
    ["Reset All"] = "Reimposta tutto",
    ["Reset %s"] = "Reimposta %s",
    ["This tab has no settings to reset."] = "Questa scheda non contiene impostazioni da reimpostare.",
    ["Search"] = "Cerca",
    ["Reset this tab"] = "Reimposta scheda",
    ["No matching options."] = "Nessuna opzione trovata.",
    ["Clear the search to reset a tab."] = "Cancella la ricerca per reimpostare una scheda.",
    ["Restore this tab's defaults. Saved sounds, profiles, trainer data and recorded times are kept."] = "Ripristina i valori predefiniti di questa scheda. Suoni, profili, dati degli istruttori e tempi salvati vengono conservati.",
    ["New Guild Record!"] = "Nuovo record della gilda!",
    ["Delete"] = "Elimina",
    ["Unknown"] = "Sconosciuto",
    ["Local"] = "Locale",
    ["Direct"] = "Diretto",
    ["Relayed"] = "Inoltrato",
    ["Received from: %s"] = "Ricevuto da: %s",
    ["Received at: %s"] = "Ricevuto il: %s",
    ["Record source: %s"] = "Origine del record: %s",
    ["Warning: You are about to remove this record for everyone online right now. This is not reversable."] = "Attenzione: stai per eliminare questo record per tutti gli utenti attualmente online. Questa azione è irreversibile.",
    ["Delete this record for all online users."] = "Elimina questo record per tutti gli utenti online.",

    ["Share level times with guild"] = "Condividi i tempi di livello con la gilda",
    ["Share completed level times with guild members using GLU and show guild records in Level History."] = "Condivide i tempi dei livelli completati con i membri della gilda che usano GLU e mostra i record della gilda nella cronologia dei livelli.",
    ["Guild record"] = "Record della gilda",

    ["%s (recommended for gamepad)"] = "%s (consigliato per controller)",
    ["%s hue"] = "Tonalità: %s",
    ["%s rotation"] = "Rotazione: %s",
    ["A to clear"] = "A: cancella",
    ["A to play"] = "A: riproduci",
    ["A to preview"] = "A: anteprima",
    ["A to print"] = "A: mostra rapporto",
    ["A to reset"] = "A: reimposta",
    ["A trainer rescan is required."] = "Occorre registrare di nuovo i dati di un istruttore.",
    ["Abilities"] = "Abilità",
    ["Abilities header"] = "Intestazione delle abilità",
    ["Ability icon border"] = "Bordo delle icone delle abilità",
    ["Adjust"] = "Regola",
    ["Alarm Clock"] = "Sveglia",
    ["Alliance"] = "Alleanza",
    ["Alliance ring"] = "Cornice dell’Alleanza",
    ["Allow click-through"] = "Lascia passare i clic",
    ["Alternate"] = "Alterna",
    ["Ambience"] = "Ambiente",
    ["Animation"] = "Animazione",
    ["Animation speed"] = "Velocità animazione",
    ["Appearance"] = "Aspetto",
    ["Auction Window Open"] = "Apertura della casa d’aste",
    ["Auto (below preview)"] = "Automatico (sotto l’anteprima)",
    ["Auto Detect"] = "Rilevamento automatico",
    ["Automatically save trainer data"] = "Salva automaticamente i dati degli istruttori",
    ["Background"] = "Sfondo",
    ["Background hue"] = "Tonalità dello sfondo",
    ["Background opacity"] = "Opacità dello sfondo",
    ["Background texture"] = "Texture dello sfondo",
    ["Black Metal"] = "Metallo nero",
    ["Bloodlord Mandokir"] = "Signore del Sangue Mandokir",
    ["Bottom edge"] = "Bordo inferiore",
    ["Bottom-left corner"] = "Angolo inferiore sinistro",
    ["Bottom-right corner"] = "Angolo inferiore destro",
    ["by %s"] = "di %s",
    ["Cache Status"] = "Stato della cache",
    ["Cache status unavailable."] = "Stato della cache non disponibile.",
    ["Center"] = "Centro",
    ["Changes apply after reloading the UI."] = "Le modifiche si applicano ricaricando l’interfaccia.",
    ["Class icon"] = "Icona della classe",
    ["Clear trainer cache"] = "Svuota cache degli istruttori",
    ["Click to open options"] = "Clicca per aprire le opzioni",
    ["Close"] = "Chiudi",
    ["Colors"] = "Colori",
    ["Compact Layout"] = "Layout compatto",
    ["Controller glyphs"] = "Icone dei pulsanti del controller",
    ["Controller menu frame strata"] = "Livello di visualizzazione del menu controller",
    ["Copper ring"] = "Cornice di rame",
    ["Custom"] = "Personalizzato",
    ["Custom sound"] = "Suono personalizzato",
    ["Custom sound file"] = "File audio personalizzato",
    ["Debug"] = "Debug",
    ["Default font"] = "Carattere predefinito",
    ["Dialog"] = "Dialogo",
    ["Display duration"] = "Durata visualizzazione",
    ["Don't show until combat ends"] = "Mostra al termine del combattimento",
    ["Drag to move"] = "Trascina per spostare",
    ["Enable addon"] = "Attiva addon",
    ["Enable debug commands"] = "Attiva comandi di debug",
    ["Equal-width stat text"] = "Uniforma la larghezza del testo delle statistiche",
    ["Fill"] = "Riempi",
    ["Filter grimoires by active pet"] = "Filtra i grimori per famiglio evocato",
    ["Flavor: %s\nClass: %s\nCached abilities: %d\nLast trainer: %s\nLast scan: %s\nSchema: %d%s"] = "Versione del gioco: %s\nClasse: %s\nAbilità in cache: %d\nUltimo istruttore: %s\nUltima registrazione: %s\nSchema: %d%s",
    ["Flip H"] = "Specchia orizzontalmente",
    ["Flip V"] = "Specchia verticalmente",
    ["Font"] = "Carattere",
    ["Frame"] = "Cornice",
    ["Frame hue"] = "Tonalità della cornice",
    ["Frame strata"] = "Livello di visualizzazione della cornice",
    ["Fullscreen"] = "Schermo intero",
    ["Fullscreen Dialog"] = "Dialogo a schermo intero",
    ["GnomeLevelUp - Controller options"] = "GnomeLevelUp - Opzioni controller",
    ["Gnomeregan"] = "Gnomeregan",
    ["Hide Blizzard level-up toast"] = "Nascondi avviso di livello di Blizzard",
    ["High"] = "Alto",
    ["Horde"] = "Orda",
    ["Horde ring"] = "Cornice dell’Orda",
    ["Ignore mouseover delay"] = "Non ritardare la chiusura al passaggio del mouse",
    ["Improved value"] = "Valore dopo l’avanzamento di livello",
    ["Include profession trainers"] = "Includi istruttori delle professioni",
    ["Language"] = "Lingua",
    ["Left"] = "Sinistra",
    ["Left edge"] = "Bordo sinistro",
    ["Level %d"] = "Livello %d",
    ["Level Up (default)"] = "Avanzamento di livello (predefinito)",
    ["Level number"] = "Numero del livello",
    ["Lock Location"] = "Blocca posizione",
    ["Low"] = "Basso",
    ["Master"] = "Volume generale",
    ["Medium"] = "Medio",
    ["Mode"] = "Modalità",
    ["Modern"] = "Moderno",
    ["Move"] = "Sposta",
    ["Music"] = "Musica",
    ["Mute Blizzard level-up sound"] = "Disattiva suono di livello di Blizzard",
    ["Never"] = "Mai",
    ["New trainer entries saved: %d (%s)."] = "Nuove voci salvate: %d (istruttore: %s).",
    ["No new skills this level"] = "Nessuna nuova abilità a questo livello",
    ["No portrait ring"] = "Nessuna cornice",
    ["No stat changes"] = "Nessuna modifica alle statistiche",
    ["No trainer data for this class.\nVisit your class trainer."] = "Nessun dato per questa classe.\nVisita il tuo istruttore di classe.",
    ["No unlearned skills available"] = "Nessuna abilità da apprendere",
    ["None"] = "Nessuno",
    ["Off"] = "Disattivato",
    ["On"] = "Attivato",
    ["Hide rank upgrades"] = "Nascondi i gradi superiori",
    ["Show new abilities"] = "Mostra nuove abilità",
    ["Show abilities, spell ranks, and training unlocks in the level-up popup and timeline."] = "Mostra abilità, gradi degli incantesimi e tecniche da apprendere nella finestra del nuovo livello e sulla linea del tempo.",
    ["Only show the latest spell rank"] = "Mostra solo il grado più alto",
    ["When several ranks of a spell are available, show only the highest unlearned rank."] = "Se sono disponibili più gradi di una magia, mostra solo il grado più alto che non hai ancora appreso.",
    ["Only skills unlocked at this level"] = "Solo abilità sbloccate a questo livello",
    ["Open Controller Options"] = "Apri opzioni controller",
    ["Place your custom sound somewhere in your WoW directory, then input the location below. For example %s, then hit the %s button and restart WoW.\n\nCustom sounds must be in %s or %s format. Do not place it in your Addons folder or it may be deleted by the Curse Client."] = "Metti il tuo suono personalizzato in una posizione nella cartella di WoW, poi inserisci il percorso qui sotto. Ad esempio %s, poi premi il pulsante %s e riavvia WoW.\n\nI suoni personalizzati devono essere in formato %s o %s. Non metterli nella cartella Addons, perché il client Curse potrebbe eliminarli.",
    ["Play sound"] = "Riproduci suono",
    ["Play sound on level up"] = "Riproduci suono all’avanzamento di livello",
    ["Player portrait"] = "Ritratto del personaggio",
    ["Popup scale"] = "Scala dell’avviso di livello",
    ["Portrait"] = "Ritratto",
    ["Portrait border"] = "Bordo del ritratto",
    ["Portrait ring"] = "Cornice del ritratto",
    ["Portrait ring hue"] = "Tonalità della cornice del ritratto",
    ["Portrait ring offset X"] = "Spostamento X della cornice",
    ["Portrait ring offset Y"] = "Spostamento Y della cornice",
    ["Portrait ring scale"] = "Scala della cornice del ritratto",
    ["Preview Level-Up"] = "Anteprima dell’avviso",
    ["Print performance report"] = "Mostra rapporto prestazioni",
    ["Quest Complete"] = "Missione completata",
    ["Ready Check"] = "Appello",
    ["Reduced motion"] = "Riduci animazioni",
    ["Refresh Cache Status"] = "Aggiorna stato della cache",
    ["Reload UI"] = "Ricarica interfaccia",
    ["Reset Appearance"] = "Reimposta aspetto",
    ["Reset all options"] = "Reimposta tutte le opzioni",
    ["Reset performance data"] = "Azzera dati prestazioni",
    ["Reset to Defaults"] = "Valori predefiniti",
    ["Right"] = "Destra",
    ["Right edge"] = "Bordo destro",
    ["Right-click to close"] = "Clic destro per chiudere",
    ["Right-click to toggle the addon"] = "Clic destro per attivare o disattivare l’addon",
    ["Section divider"] = "Separatore delle sezioni",
    ["Section padding"] = "Spaziatura delle sezioni",
    ["Select"] = "Seleziona",
    ["Show Hunter pet abilities"] = "Mostra abilità dei famigli del Cacciatore",
    ["Show Warlock pet abilities"] = "Mostra abilità dei famigli dello Stregone",
    ["Show all available grimoires"] = "Mostra tutti i grimori disponibili",
    ["Show learning costs"] = "Mostra costi di apprendimento",
    ["Show minimap button"] = "Mostra pulsante della minimappa",
    ["Show text shadows"] = "Mostra ombre del testo",
    ["Show time played this level"] = "Mostra tempo per salire di livello",
    ["Show unlearned weapon skills"] = "Mostra competenze nelle armi non apprese",
    ["Skipped %d future skills without a readable required level."] = "Ignorate %d abilità di livelli superiori senza un livello richiesto leggibile.",
    ["Slide direction"] = "Direzione di scorrimento",
    ["Some options are not available in the controller menu."] = "Alcune opzioni non sono disponibili nel menu del controller.",
    ["Sound"] = "Audio",
    ["Sound Effects"] = "Effetti sonori",
    ["Sound channel"] = "Canale audio",
    ["Sound volume"] = "Volume audio",
    ["Stat name / old value"] = "Statistica / valore precedente",
    ["Stats Gained"] = "Incrementi delle statistiche",
    ["Stats header"] = "Intestazione delle statistiche",
    ["Steel ring"] = "Cornice d’acciaio",
    ["Stretch"] = "Estendi",
    ["Suspend Preview"] = "Mantieni visibile l’anteprima",
    ["Tabs"] = "Schede",
    ["Text"] = "Testo",
    ["Textures"] = "Texture",
    ["The level-up screen failed to display (see above). Please report this error."] = "Impossibile mostrare l’avviso di livello (vedi sopra). Segnala questo errore.",
    ["Theme"] = "Tema",
    ["Tile"] = "Ripeti",
    ["Time to level: %dh %02dm"] = "Tempo per salire di livello: %d h %02d min",
    ["Time to level: %dm %02ds"] = "Tempo per salire di livello: %d min %02d s",
    ["Time to level: %ds"] = "Tempo per salire di livello: %d s",
    ["Title"] = "Titolo",
    ["Tooltip (highest)"] = "Tooltip (livello più alto)",
    ["Top edge"] = "Bordo superiore",
    ["Top-left corner"] = "Angolo superiore sinistro",
    ["Top-right corner"] = "Angolo superiore destro",
    ["Trainer Data"] = "Dati degli istruttori",
    ["Trainer data was updated. Visit your class trainer once to rescan skills and costs."] = "I dati degli istruttori sono stati aggiornati. Visita il tuo istruttore di classe per registrare abilità e costi.",
    ["Use class colors"] = "Usa colori di classe",
    ["Use horizontal scrolling"] = "Usa scorrimento orizzontale",
    ["Version %s"] = "Versione %s",
    ["Grimoires"] = "Grimori",
    ["Weapon skills: %s"] = "Competenze nelle armi: %s",
    ["Wood Panel"] = "Pannello di legno",
    ["addon %s"] = "Addon %s",
    ["error:"] = "Errore:",
    ["this trainer"] = "questo istruttore",
    ["unknown"] = "sconosciuto",
} end)

-- Register the startup message before selecting the initial language.
-- Core applies the saved choice at ADDON_LOADED.
RegisterLocaleBuilder("itIT", function() return {
    ["Welcome to GnomeLevelUp! As of 1.4.0 you no longer need to scan trainers manually, the list is pre-populated! Please report any issues you encounter to me on GitHub or Curseforge!"] = "Benvenuto in GnomeLevelUp! Dalla versione 1.4.0 non è più necessario scansionare manualmente gli istruttori: l’elenco è già incluso! Segnalami eventuali problemi su GitHub o Curseforge!",
} end)

-- Trainer-change monitoring and report export.
RegisterLocaleBuilder("itIT", function() return {
    ["Check trainer lists for catalogue changes"] = "Controlla le modifiche agli elenchi degli istruttori",
    ["Export trainer report"] = "Esporta rapporto sugli istruttori",
    ["No trainer catalogue differences have been recorded."] = "Non sono state registrate differenze rispetto al catalogo degli istruttori.",
    ["After /reload or logout, send the saved file to the addon author on GitHub or Curseforge. It includes your GnomeLevelUp settings. Alternatively, copy the report-only JSON below."] = "Dopo /reload o la disconnessione, invia il file salvato all’autore dell’addon su GitHub o Curseforge. Include le impostazioni di GnomeLevelUp. In alternativa, copia il JSON qui sotto, che contiene solo il rapporto.",
    ["A change in the trainer data has been detected, please type /glu trainerreport and submit the file to me!"] = "È stata rilevata una modifica ai dati degli istruttori. Digita /glu trainerreport e inviami il file!",
    ["Report options: type %s to open the export window and copy report-only JSON."] = "Opzioni del rapporto: digita %s per aprire la finestra di esportazione e copiare il JSON contenente solo il rapporto.",
    ["Trainer reports cleared."] = "Rapporti sugli istruttori cancellati.",
    ["Saved report file after /reload or logout (inside your current WoW client folder): %s"] = "File del rapporto dopo /reload o la disconnessione (nella cartella del client WoW attuale): %s",
    ["Report file: %s"] = "File del rapporto: %s",
} end)

-- Level-up visual effects and ability classification.
RegisterLocaleBuilder("itIT", function() return {
    ["Portrait pulse and starburst"] = "Impulso e bagliore del ritratto",
    ["Highlight new abilities"] = "Evidenzia nuove abilità",
    ["Emphasize stat gains"] = "Evidenzia aumenti delle statistiche",
    ["New ability"] = "Nuova abilità",
    ["Current rank"] = "Grado attuale",
    ["Rank upgrade"] = "Aumento di grado",
} end)

-- Optional texture effects, shared by both Animation menus.
RegisterLocaleBuilder("itIT", function() return {
    ["Portrait sparks"] = "Scintille del ritratto",
    ["Background embers"] = "Braci sullo sfondo",
    ["Frame edge glow"] = "Bagliore della cornice",
} end)

-- Debug-only particle tuning. Counts, size and peak opacity are independent.
RegisterLocaleBuilder("itIT", function() return {
    ["Portrait mote count"] = "Particelle del ritratto : numero",
    ["Portrait mote size (%)"] = "Particelle del ritratto : dimensione (%)",
    ["Portrait mote opacity (%)"] = "Particelle del ritratto : opacità (%)",
    ["Starburst mote count"] = "Particelle del bagliore : numero",
    ["Starburst mote size (%)"] = "Particelle del bagliore : dimensione (%)",
    ["Starburst mote opacity (%)"] = "Particelle del bagliore : opacità (%)",
    ["Background ember count"] = "Braci dello sfondo : numero",
    ["Background ember size (%)"] = "Braci dello sfondo : dimensione (%)",
    ["Background ember opacity (%)"] = "Braci dello sfondo : opacità (%)",
    ["Ability sparkle count"] = "Scintille delle abilità : numero",
    ["Ability sparkle size (%)"] = "Scintille delle abilità : dimensione (%)",
    ["Ability sparkle opacity (%)"] = "Scintille delle abilità : opacità (%)",
} end)

-- Portrait settle, fixed-position stat counters and centre-out dividers.
RegisterLocaleBuilder("itIT", function() return {
    ["Portrait and ring settle"] = "Assestamento di ritratto e cornice",
    ["Reveal dividers"] = "Comparsa dei separatori",
} end)
RegisterLocaleBuilder("itIT", function() return { ["Animated Elements"] = "Elementi animati" } end)
RegisterLocaleBuilder("itIT", function() return {
    ["Starburst opacity (%)"] = "Opacità della raggiera (%)",
    ["Portrait pulse opacity (%)"] = "Opacità dell’impulso del ritratto (%)",
    ["Frame edge glow opacity (%)"] = "Opacità del bagliore del bordo (%)",
} end)
RegisterLocaleBuilder("itIT", function() return {
    ["Copy"] = "Copia",
    ["Press Ctrl+C to copy. The field clears afterward."] = "Premi Ctrl+C per copiare. Il campo verrà poi svuotato.",
} end)

-- Profile controls and sharing messages.
RegisterLocaleBuilder("itIT", function() return {
    ["Profile"] = "Profilo",
    ["Save per Character"] = "Salva per personaggio",
    ["Profile name"] = "Nome del profilo",
    ["Create profile"] = "Crea profilo",
    ["Import / export"] = "Importa / esporta",
    ["Import profile"] = "Importa profilo",
    ["Export profile"] = "Esporta profilo",
    ["Changes are saved automatically."] = "Le modifiche vengono salvate automaticamente.",
    ["Profile created."] = "Profilo creato.",
    ["Profile imported."] = "Profilo importato.",
    ["Invalid profile string or profile name."] = "Stringa o nome del profilo non validi.",
    ["Enter a unique profile name (up to 80 characters)."] = "Inserisci un nome di profilo univoco (fino a 80 caratteri).",
    ["Imported profile"] = "Profilo importato",
    ["Press Ctrl+C to copy."] = "Premi Ctrl+C per copiare.",
} end)

-- Profile-sharing window.
RegisterLocaleBuilder("itIT", function() return {
    ["Profile name (optional)"] = "Nome del profilo (facoltativo)",
    ["Invalid profile string."] = "Stringa del profilo non valida.",
    ["Invalid profile settings."] = "Impostazioni del profilo non valide.",
} end)

-- Profile management.
RegisterLocaleBuilder("itIT", function() return {
    ["Rename profile"] = "Rinomina profilo",
    ["Delete profile"] = "Elimina profilo",
    ["Profile renamed."] = "Profilo rinominato.",
    ["Profile deleted."] = "Profilo eliminato.",
    ["Default profile cannot be renamed or deleted."] = "Il profilo Default non può essere rinominato o eliminato.",
    ["Profile not found."] = "Profilo non trovato.",
    ["Profile limit reached (50)."] = "Limite di profili raggiunto (50).",
    ["Delete profile \"%s\"?"] = "Eliminare il profilo \"%s\"?",
    ["Cancel"] = "Annulla",
    ["Manage profiles"] = "Gestisci profili",
} end)

-- First-run setup.
RegisterLocaleBuilder("itIT", function() return {
    ["GLU First Time Setup"] = "GLU — Configurazione iniziale",
    ["Finish setup"] = "Completa configurazione",
    ["Change these choices anytime in Options."] = "Puoi modificare queste scelte in qualsiasi momento nelle opzioni.",
} end)

-- Setup shortcuts for pet training and motion.
RegisterLocaleBuilder("itIT", function() return {
    ["Show pet skills"] = "Mostra abilità dei famigli",
    ["Enable animations"] = "Abilita animazioni",
} end)

-- Setup heading.
RegisterLocaleBuilder("itIT", function() return { ["Welcome to GnomeLevelUp!"] = "Benvenuto in GnomeLevelUp!" } end)

-- Decorative effects master switch.
RegisterLocaleBuilder("itIT", function() return { ["Background animations"] = "Animazioni di sfondo" } end)

-- Popup orientation, independent of Compact Layout.
RegisterLocaleBuilder("itIT", function() return { ["Horizontal layout"] = "Disposizione orizzontale" } end)
RegisterLocaleBuilder("itIT", function() return { ["Player 3D portrait"] = "Ritratto 3D del giocatore" } end)
RegisterLocaleBuilder("itIT", function() return { ["3D model rotation (degrees)"] = "Rotazione modello 3D (gradi)", ["3D model depth"] = "Profondità modello 3D", ["3D model horizontal position"] = "Posizione orizzontale modello 3D", ["3D model vertical position"] = "Posizione verticale modello 3D", ["3D model scale (%)"] = "Scala modello 3D (%)" } end)
RegisterLocaleBuilder("itIT", function() return { ["3D mask size (%)"] = "Dimensione maschera 3D (%)" } end)
RegisterLocaleBuilder("itIT", function() return { ["3D viewport size (%)"] = "Dimensione area di visualizzazione 3D (%)" } end)
RegisterLocaleBuilder("itIT", function() return { ["Milestone Animations"] = "Animazioni dei traguardi" } end)

-- Milestone firework debug tuning.
RegisterLocaleBuilder("itIT", function() return { ["Firework size (%)"] = "Dimensione fuochi d’artificio (%)", ["Firework opacity (%)"] = "Opacità fuochi d’artificio (%)" } end)

-- Non-Modern content inset debug control.
RegisterLocaleBuilder("itIT", function() return { ["Frame inset (px)"] = "Margine della cornice (px)" } end)

-- Optional popup finishing effects.
RegisterLocaleBuilder("itIT", function() return { ["Portrait ring glint"] = "Bagliore dell’anello del ritratto", ["Closing animation"] = "Animazione di chiusura" } end)
RegisterLocaleBuilder("itIT", function() return { ["Screenshot milestones"] = "Screenshot ai traguardi" } end)
RegisterLocaleBuilder("itIT", function() return { ["Portrait motes"] = "Particelle del ritratto", ["Background motes"] = "Particelle di sfondo" } end)
RegisterLocaleBuilder("itIT", function() return { ["3D Portraits may consume more memory."] = "I ritratti 3D possono consumare più memoria." } end)

-- Retail stat preferences and abbreviated number units.
RegisterLocaleBuilder("itIT", function() return {
    ["Shorten stat totals"] = "Abbrevia i totali delle statistiche",
    ["Relevant stats only"] = "Solo statistiche rilevanti",
    ["%sk"] = "%sk", ["%sm"] = "%sM", ["%sb"] = "%s mld",
} end)

-- Sound choices without an independent volume override.
RegisterLocaleBuilder("itIT", function() return { ["Uses game volume"] = "Usa il volume del gioco" } end)

-- Personal-best level time comparison.
RegisterLocaleBuilder("itIT", function() return {
    ["Show faster leveling times"] = "Mostra i nuovi record di avanzamento di livello",
    ["Fastest level: %s"] = "Nuovo record: %s",
    ["%dh %02dm %02ds"] = "%dh %02dmin %02ds", ["%dm %02ds"] = "%dmin %02ds", ["%ds"] = "%ds",
} end)

-- Max-level celebration and custom animation audio.
RegisterLocaleBuilder("itIT", function() return {
    ["Max Level Celebration"] = "Celebrazione del livello massimo",
    ["Time to max level: %s"] = "Tempo per il livello massimo: %s",
    ["%dd %02dh %02dm %02ds"] = "%dg %02dh %02dmin %02ds",
    ["Portrait impact sound"] = "Suono dell’impatto del ritratto",
    ["Starburst sound"] = "Suono del bagliore del ritratto",
} end)

-- Level-time clock and record replacement.
RegisterLocaleBuilder("itIT", function() return {
    ["Time to Level: %s"] = "Tempo per salire di livello: %s",
    ["New fastest time!:"] = "Nuovo miglior tempo!:",
    ["New fastest time!: %s"] = "Nuovo miglior tempo!: %s",
} end)
RegisterLocaleBuilder("itIT", function() return {
    ["Glint finishing spark"] = "Scintilla finale del riflesso",
    ["Portrait shine"] = "Bagliore del ritratto",
    ["Ring surges"] = "Scariche dell’anello",
    ["Max-level portrait sparks"] = "Scintille del ritratto al livello massimo",
} end)
RegisterLocaleBuilder("itIT", function() return {
    ["New Best Time!"] = "Nuovo miglior tempo!",
    ["Fastest Time: %s"] = "Miglior tempo: %s",
} end)
RegisterLocaleBuilder("itIT", function() return {
    ["Abbreviate stat names"] = "Abbrevia i nomi delle statistiche",
} end)
RegisterLocaleBuilder("itIT", function() return {
    ["%sM %sk"] = "%sM %sk",
    ["Recorded level timers and best times reset for this character."] = "Tempi di livello e record salvati di questo personaggio azzerati.",
} end)

-- Classic Mode and first-time setup descriptions.
RegisterLocaleBuilder("itIT", function() return {
    ["Classic Mode"] = "Modalità classica",
    ["Choose the language used by GLU."] = "Scegli la lingua di GLU.",
    ["Choose the popup background and frame style."] = "Scegli lo sfondo e la cornice della finestra.",
    ["Arrange portrait, stats and abilities side by side."] = "Disponi ritratto, statistiche e abilità fianco a fianco.",
    ["Choose the artwork shown in the portrait ring."] = "Scegli l’immagine nel ritratto.",
    ["Show the level timer and celebrate new best times."] = "Mostra il tempo del livello e celebra i nuovi record.",
    ["Use a smaller vertical popup with less empty space."] = "Usa una finestra verticale più compatta.",
    ["Show Hunter pet skills and Warlock pet training."] = "Mostra le abilità dei famigli di cacciatore e stregone.",
    ["No decorative animations, similar to earlier GLU releases."] = "Nessuna animazione decorativa, come nelle versioni precedenti di GLU.",
    ["Close the popup by right-clicking it."] = "Chiudi la finestra con un clic destro.",
    ["Allow the popup to close while the pointer is over it."] = "Consenti la chiusura con il puntatore sulla finestra.",
    ["Use your class colour for popup accents and text."] = "Usa il colore di classe per testo e decorazioni.",
    ["Choose the controller button symbols shown in hints."] = "Scegli i simboli dei pulsanti del controller.",
    ["Show weapon training available to your character."] = "Mostra l’addestramento alle armi disponibile.",
    ["Show the money required to learn abilities."] = "Mostra il costo di apprendimento delle abilità.",
    ["Abbreviate large stat totals without changing gain counters."] = "Abbrevia i totali elevati senza cambiare gli incrementi.",
    ["Show only stats relevant to your current class and specialization."] = "Mostra solo le statistiche utili alla classe e specializzazione.",
} end)

-- Independent typography and combined level-up summaries.
RegisterLocaleBuilder("itIT", function() return {
    ["Stat text size"] = "Dimensione del testo delle statistiche",
    ["Heading text size"] = "Dimensione dei titoli",
    ["Time to Level text size"] = "Dimensione del testo del tempo di livello",
    ["Level %d - %d"] = "Livelli %d - %d",
    ["Time for %d levels: %s"] = "Tempo per %d livelli: %s",
} end)

-- Optional secondary-stat page. Values come from the selected client flavour.
RegisterLocaleBuilder("itIT", function() return {
    ["Show secondary stats"] = "Mostra statistiche secondarie",
    ["Secondary Stats"] = "Statistiche secondarie",
    ["Replace primary stats with secondary stats halfway through the popup."] = "Sostituisce le statistiche primarie con quelle secondarie a metà della durata della finestra.",
    ["Crit. Strike"] = "Critico",
    ["Haste"] = "Celerità",
    ["Mastery"] = "Maestria",
    ["Versatility"] = "Versatilità",
    ["Hit Chance"] = "Probabilità di colpire",
    ["Expertise"] = "Perizia",
    ["Attack Power"] = "Potenza d’attacco",
    ["Ranged Attack Power"] = "Potenza d’attacco a distanza",
    ["Spell Power"] = "Potenza magica",
    ["Healing Power"] = "Potenza di cura",
    ["Armor"] = "Armatura",
    ["Defense"] = "Difesa",
    ["Dodge"] = "Schivata",
    ["Parry"] = "Parata",
    ["Block"] = "Blocco",
    ["Armor Penetration"] = "Penetrazione dell’armatura",
    ["Mana per 5 sec"] = "Mana ogni 5 s",
} end)

-- Shared descriptions for controller and standard Options.
RegisterLocaleBuilder("itIT", function() return {
    ["Choose the artwork around the portrait."] = "Scegli la grafica intorno al ritratto.",
    ["Choose artwork for textured themes."] = "Scegli la grafica dei temi con texture.",
    ["Stretch or tile the background artwork."] = "Estendi o ripeti la texture di sfondo.",
    ["Adjust how dark the background appears."] = "Regola quanto appare scuro lo sfondo.",
    ["Seconds the popup stays visible after its entrance."] = "Secondi di visibilità dopo l’animazione di entrata.",
    ["Resize the whole popup in the current layout."] = "Ridimensiona tutta la finestra nella disposizione attuale.",
    ["Resize this text while keeping long lines inside the frame."] = "Ridimensiona il testo mantenendo le righe lunghe nel riquadro.",
    ["Prevent dragging the popup to a new position."] = "Impedisci di trascinare la finestra altrove.",
    ["Show a test popup without changing level history."] = "Mostra una prova senza modificare la cronologia dei livelli.",
    ["Restore default appearance settings."] = "Ripristina le impostazioni grafiche predefinite.",
    ["Enable or disable the GLU level-up popup."] = "Attiva o disattiva la finestra di aumento di livello di GLU.",
    ["Hide Blizzard's visual level-up notification."] = "Nascondi l’avviso visivo di aumento di livello di Blizzard.",
    ["Delay the popup until combat ends."] = "Rimanda la finestra alla fine del combattimento.",
    ["Show the GLU shortcut on the minimap."] = "Mostra il collegamento GLU sulla minimappa.",
    ["Let clicks pass through the popup to the game."] = "Lascia passare i clic attraverso la finestra verso il gioco.",
    ["Choose how high this window sits above other interface elements."] = "Scegli la priorità della finestra sugli altri elementi dell’interfaccia.",
    ["Align stat labels, totals, arrows and gains in shared columns."] = "Allinea nomi, totali, frecce e incrementi in colonne comuni.",
    ["Use short stat labels, including secondary stats."] = "Usa nomi brevi anche per le statistiche secondarie.",
    ["Take a screenshot when a real level-up matches the selected milestone interval."] = "Cattura una schermata quando un aumento di livello effettivo corrisponde all’intervallo dei traguardi selezionato.",
    ["Save available training information when visiting trainers."] = "Salva gli addestramenti disponibili quando visiti un istruttore.",
    ["Include profession training in trainer scans."] = "Includi le professioni nelle scansioni degli istruttori.",
    ["Show unlocks from the gained level instead of earlier levels."] = "Mostra gli sblocchi del livello raggiunto anziché quelli precedenti.",
    ["Hide rank upgrades and show only new abilities."] = "Nascondi gli avanzamenti di grado e mostra solo nuove abilità.",
    ["Include training abilities for your character's pet."] = "Includi le abilità di addestramento del famiglio.",
    ["Show grimoires for your currently summoned pet."] = "Mostra i grimori del famiglio attualmente evocato.",
    ["Scroll long ability lists sideways instead of adding more rows."] = "Scorri lateralmente gli elenchi lunghi invece di aggiungere righe.",
    ["Play the selected replacement sound on level-up."] = "Riproduci il suono sostitutivo scelto all’aumento di livello.",
    ["Silence Blizzard's ding when using a replacement sound."] = "Disattiva il suono Blizzard quando usi un suono sostitutivo.",
    ["Choose a level-up sound; Default keeps Blizzard audio unchanged."] = "Scegli un suono; Predefinito lascia invariato l’audio Blizzard.",
    ["Choose which game audio channel plays GLU sounds."] = "Scegli il canale audio del gioco usato da GLU.",
    ["Adjust GLU sound volume where the client supports it."] = "Regola il volume GLU se supportato dal client.",
    ["Preview the selected sound."] = "Ascolta il suono selezionato.",
    ["Add celebration effects when crossing a ten-level milestone."] = "Aggiungi effetti quando superi un traguardo di dieci livelli.",
    ["Add celebration effects when reaching the level cap."] = "Aggiungi effetti quando raggiungi il livello massimo.",
    ["Play the portrait pulse and starburst during the entrance."] = "Anima la pulsazione e il bagliore del ritratto durante l’entrata.",
    ["Make newly learned ability icons shine."] = "Fai brillare le icone delle abilità appena apprese.",
    ["Animate stat totals and highlight their changes."] = "Anima i totali e metti in risalto i cambiamenti.",
    ["Show decorative particles around the portrait."] = "Mostra particelle decorative intorno al ritratto.",
    ["Show drifting particles behind the popup content."] = "Mostra particelle fluttuanti dietro il contenuto.",
    ["Animate a glow around textured frame edges."] = "Anima un bagliore sui bordi delle cornici con texture.",
    ["Let the portrait ring settle into place during the entrance."] = "Lascia assestare l’anello del ritratto durante l’entrata.",
    ["Animate the section divider lines."] = "Anima le linee divisorie delle sezioni.",
    ["Sweep a bright glint around the portrait ring."] = "Fai scorrere un riflesso luminoso intorno all’anello.",
    ["Choose the direction stat rows slide in from."] = "Scegli la direzione di entrata delle righe delle statistiche.",
    ["Change animation speed without changing display duration."] = "Cambia la velocità delle animazioni senza modificare la durata visibile.",
    ["Add shadows and glow behind popup text."] = "Aggiungi ombre e bagliori dietro il testo.",
    ["Use a separate selected profile for this character."] = "Usa una selezione del profilo separata per questo personaggio.",
    ["Choose the settings profile to use."] = "Scegli il profilo di impostazioni da usare.",
    ["Remove scanned trainer data; bundled trainer lists remain."] = "Elimina i dati scansionati; conserva gli elenchi inclusi.",
    ["Restore default addon settings."] = "Ripristina le impostazioni predefinite dell’addon.",
    ["Open controls to create, rename or delete profiles."] = "Apri i comandi per creare, rinominare o eliminare profili.",
    ["Reload the interface to apply pending changes."] = "Ricarica l’interfaccia per applicare le modifiche in sospeso.",
    ["Share settings by copying a profile code."] = "Condividi le impostazioni copiando un codice profilo.",
    ["Choose the font used by popup text."] = "Scegli il carattere del testo della finestra.",
    ["Pause a test popup's timeout only while Options is open."] = "Sospendi il tempo della prova solo mentre le Opzioni sono aperte.",
} end)

-- Minimap preview shortcut.
RegisterLocaleBuilder("itIT", function() return { ["Middle-click: Preview Level-Up"] = "Clic centrale: anteprima del passaggio di livello" } end)

-- Version 1.5.2 timing and replay controls.
RegisterLocaleBuilder("itIT", function() return {
    ["Switch to secondary stats at"] = "Passa alle statistiche secondarie al",
    ["Choose the percentage of display time spent on primary stats."] = "Scegli la percentuale del tempo di visualizzazione dedicata alle statistiche principali.",
    ["Replace primary stats with secondary stats during the popup."] = "Sostituisce le statistiche principali con quelle secondarie durante l’avviso.",
    ["Right-click: Replay last level-up"] = "Clic destro: ripeti l’ultimo passaggio di livello",
    ["No recorded level-up to replay yet."] = "Nessun passaggio di livello registrato da ripetere.",
} end)

-- Complete main-menu help and expanded animation descriptions.
RegisterLocaleBuilder("itIT", function() return {
    ["Adjust the space between popup sections."] = "Regola lo spazio tra le sezioni dell’avviso.",
    ["Compare trainer services with the bundled catalogue and offer a report when they differ."] = "Confronta i servizi degli istruttori con il catalogo incluso e propone un rapporto in caso di differenze.",
    ["Open saved trainer differences and instructions for exporting a report."] = "Apre le differenze salvate e le istruzioni per esportare un rapporto.",
    ["Include available Warlock grimoires for every demon instead of only the active pet."] = "Include i grimori disponibili per tutti i demoni dello stregone, non solo il famiglio attivo.",
    ["Enter an audio path, kit:888 for a SoundKit ID, or file:569593 (or just 569593) for a FileDataID. For your own OGG or MP3, store it in Interface, such as Interface\\MySounds\\ding.ogg, and restart WoW. Theme addons and addons using LibSharedMedia can also provide sounds."] = "Inserisci un percorso audio, kit:888 per un ID SoundKit o file:569593 (o solo 569593) per un FileDataID. Salva i tuoi file OGG o MP3 in Interface, ad esempio Interface\\MySounds\\ding.ogg, e riavvia WoW. Anche gli addon di temi e quelli che usano LibSharedMedia possono fornire suoni.",
    ["Show advanced tuning controls, test commands and performance counters."] = "Mostra regolazioni avanzate, comandi di prova e contatori delle prestazioni.",
    ["Print measured addon timings in chat. Debug mode must be enabled to collect them."] = "Stampa i tempi misurati in chat. Attiva il debug per raccoglierli.",
    ["Clear performance counters before measuring another popup."] = "Azzera i contatori prima di misurare un altro avviso.",
    ["Choose automatic client detection or force Retail or Forever rules."] = "Scegli il rilevamento automatico del client oppure forza le regole Retail o Forever.",
    ["Update the displayed trainer-cache information."] = "Aggiorna le informazioni visualizzate sulla cache degli istruttori.",
    ["Enter a name to create a profile or rename the current one."] = "Inserisci un nome per creare un profilo o rinominare quello attuale.",
    ["Save the current options as a new profile with the entered name."] = "Salva le opzioni attuali in un nuovo profilo con il nome inserito.",
    ["Rename the selected profile. The Default profile cannot be renamed."] = "Rinomina il profilo selezionato. Il profilo predefinito non può essere rinominato.",
    ["Delete the selected profile after confirmation. The Default profile cannot be deleted."] = "Elimina il profilo selezionato dopo conferma. Il profilo predefinito non può essere eliminato.",
    ["Restore all options to their defaults; recorded level times and trainer reports remain."] = "Ripristina le opzioni predefinite; conserva i tempi di livello e i rapporti salvati.",
    ["Move the 3D portrait closer to or farther from the camera."] = "Avvicina o allontana il ritratto 3D dalla telecamera.",
    ["Move the 3D portrait left or right inside its viewport."] = "Sposta il ritratto 3D a sinistra o destra nella sua area.",
    ["Move the 3D portrait up or down inside its viewport."] = "Sposta il ritratto 3D in alto o in basso nella sua area.",
    ["Turn the 3D portrait around its vertical axis."] = "Ruota il ritratto 3D intorno al suo asse verticale.",
    ["Change the size of the 3D character model."] = "Cambia le dimensioni del modello 3D del personaggio.",
    ["Change the circular mask that clips the 3D portrait."] = "Cambia la maschera circolare che ritaglia il ritratto 3D.",
    ["Change the 3D rendering area around the portrait."] = "Cambia l’area di rendering 3D intorno al ritratto.",
    ["Resize the ring artwork without resizing the portrait."] = "Ridimensiona la grafica dell’anello senza ridimensionare il ritratto.",
    ["Move the ring artwork left or right."] = "Sposta l’anello a sinistra o destra.",
    ["Move the ring artwork up or down."] = "Sposta l’anello in alto o in basso.",
    ["Adjust the empty inset between textured borders and popup content."] = "Regola il margine vuoto tra i bordi con texture e il contenuto dell’avviso.",
    ["Mirror this frame piece horizontally."] = "Specchia orizzontalmente questa parte della cornice.",
    ["Mirror this frame piece vertically."] = "Specchia verticalmente questa parte della cornice.",
    ["Change the colour of the named popup element. Class colours may override accent colours."] = "Cambia il colore dell’elemento indicato. I colori di classe possono sostituire i colori di risalto.",
    ["Tint this individual frame piece."] = "Colora solo questa singola parte della cornice.",
    ["Rotate this individual frame piece."] = "Ruota solo questa singola parte della cornice.",
    ["Set the number of particles for this effect. Zero hides them."] = "Imposta il numero di particelle dell’effetto. Zero le nasconde.",
    ["Resize this effect's particles as a percentage of their normal size."] = "Ridimensiona le particelle come percentuale delle dimensioni normali.",
    ["Set how opaque this effect's particles appear. Zero makes them invisible."] = "Imposta l’opacità delle particelle. Zero le rende invisibili.",
    ["Set the opacity of the named animation. Zero makes it invisible."] = "Imposta l’opacità dell’animazione indicata. Zero la rende invisibile.",
    ["Play a sound when this animation fires. Enter a WoW sound file ID; 0 silences this cue."] = "Riproduce un suono quando parte l’animazione. Inserisci un ID di file audio WoW; 0 disattiva questo suono.",
    ["Celebrate each ten-level milestone with portrait anticipation, brighter accents and extra stat effects. Classic Mode disables this flair."] = "Celebra ogni traguardo di dieci livelli con un’anticipazione del ritratto, dettagli più luminosi ed effetti sulle statistiche. La modalità classica disattiva questi ornamenti.",
    ["At the level cap, add curved class-coloured fireworks, portrait-ring sparks and stronger background motes. Classic Mode disables these effects."] = "Al livello massimo aggiunge fuochi curvi nei colori di classe, scintille sull’anello e più particelle sullo sfondo. La modalità classica disattiva questi effetti.",
    ["Pulse the portrait ring, then reveal a growing starburst behind the portrait. Milestones and max level also add a repeating portrait shine."] = "Fa pulsare l’anello e rivela una stella crescente dietro il ritratto. Traguardi e livello massimo aggiungono anche un riflesso periodico sul ritratto.",
    ["Add a reveal shine, glow and twinkling sparks to newly learned ability icons. Rank upgrades remain unhighlighted."] = "Aggiunge un riflesso iniziale, un bagliore e scintille alle abilità appena apprese. Gli aumenti di grado restano senza evidenziazione.",
    ["Count stat totals up from their old values, then flash the changed numbers. Milestones also add sparks when counting finishes."] = "Anima i totali a partire dai vecchi valori, poi illumina i numeri modificati. I traguardi aggiungono scintille al termine del conteggio.",
    ["Release small drifting lights around the portrait after its starburst. Requires Portrait pulse and starburst."] = "Rilascia piccole luci fluttuanti intorno al ritratto dopo la stella. Richiede il pulso e la stella del ritratto.",
    ["Show rising particles behind the popup. Milestones and max level increase their density; max level also speeds them up."] = "Mostra particelle che salgono dietro l’avviso. Traguardi e livello massimo ne aumentano la densità; al livello massimo sono anche più veloci.",
    ["Sweep a fading glow along textured frame edges during the opening. This effect is unavailable with Modern."] = "Fa scorrere un bagliore che svanisce sui bordi con texture durante l’apertura. Non disponibile con Moderno.",
    ["Start the portrait slightly enlarged, then ease it back to normal size. Milestones also add a brief anticipation flash."] = "Inizia con il ritratto leggermente ingrandito e lo riporta dolcemente alle dimensioni normali. I traguardi aggiungono un breve lampo anticipatorio.",
    ["Expand the section divider lines as each section enters. Classic Mode keeps the text transitions but disables this decorative reveal."] = "Espande i divisori quando entra ogni sezione. La modalità classica mantiene le transizioni del testo, ma disattiva questo ornamento.",
    ["Sweep a bright spark around the portrait ring, ending in a larger fading flare. Max level enlarges and flickers the finishing spark."] = "Fa scorrere una scintilla luminosa sull’anello, terminando con un bagliore più grande che svanisce. Al livello massimo la scintilla finale cresce e tremola.",
} end)

-- Trellis theme and independent frame selector.
RegisterLocaleBuilder("itIT", function() return { ["Trellis"] = "Graticcio" } end)

-- Flat background selector.
RegisterLocaleBuilder("itIT", function() return { ["Solid Colour"] = "Colore uniforme" } end)

-- Background colour/alpha picker help.
RegisterLocaleBuilder("itIT", function() return { ["Choose the background colour and transparency. Solid Colour uses this colour directly."] = "Scegli colore e trasparenza dello sfondo. Colore uniforme usa direttamente questo colore." } end)

-- Marine background selector.
RegisterLocaleBuilder("itIT", function() return { ["Coral"] = "Corallo" } end)

-- Scratched stone background selector.
RegisterLocaleBuilder("itIT", function() return { ["Scratched Stone"] = "Pietra graffiata" } end)

-- Independent asset hue preferences and selected-theme reset.
RegisterLocaleBuilder("itIT", function() return { ["Reset Theme Hues"] = "Ripristina tonalità del tema", ["Restore the selected background, frame and portrait ring to their default hues. Other saved hue preferences are kept."] = "Ripristina le tonalità predefinite di sfondo, cornice e anello del ritratto selezionati. Conserva le altre preferenze salvate." } end)

-- Atlas background and fill mode label.
RegisterLocaleBuilder("itIT", function() return { ["Background Fill Mode"] = "Modalità riempimento sfondo" } end)

-- Describe the distinct fill behaviours.
RegisterLocaleBuilder("itIT", function() return { ["Choose Fill to preserve proportions and crop excess, Stretch to resize to the frame, or Tile to repeat the artwork."] = "Riempi mantiene le proporzioni e ritaglia gli eccessi, Allunga adatta alla cornice e Ripeti ripete il motivo." } end)

-- Background-only names; faction theme/frame names remain unchanged.
RegisterLocaleBuilder("itIT", function() return { ["Alliance Brick"] = "Mattoni dell’Alleanza" } end)

-- Debug-only Options memory readout.
RegisterLocaleBuilder("itIT", function() return { ["Memory: %s"] = "Memoria: %s", ["Memory: unavailable"] = "Memoria: non disponibile" } end)

-- Profiling is independent of debug commands and disabled after reload.
RegisterLocaleBuilder("itIT", function() return { ["Performance profiling enabled."] = "Profilazione prestazioni attivata.", ["Performance profiling disabled."] = "Profilazione prestazioni disattivata.", ["Profiling is off. Use /glu perf on to record measurements."] = "La profilazione è disattivata. Usa /glu perf on per registrare misurazioni." } end)

-- Profiling command help retains literal slash commands.
RegisterLocaleBuilder("itIT", function() return { ["  /glu perf on|off   - start or stop performance profiling (off after reload)"] = "  /glu perf on|off   - avvia/arresta la profilazione (disattivata al ricaricamento)", ["  /glu perf          - print recorded performance diagnostics"] = "  /glu perf          - mostra la diagnostica prestazioni registrata" } end)

-- Level history, account comparisons and temporary debug samples.
RegisterLocaleBuilder("itIT", function() return { ["Level History"] = "Cronologia livelli", ["Compare account-wide bests"] = "Confronta i record dell’account", ["Compare new level times with your fastest recorded level across characters in the same game mode."] = "Confronta i nuovi tempi con il livello più rapido registrato tra i personaggi nella stessa modalità di gioco.", ["Character"] = "Personaggio", ["Choose a character whose recorded level times you want to view."] = "Scegli il personaggio di cui consultare i tempi.", ["History mode"] = "Modalità cronologia", ["View Retail or Forever history. Records are kept separate."] = "Mostra la cronologia Retail o Forever. I dati restano separati.", ["Reset this character's times"] = "Azzera i tempi del personaggio", ["Clear this character's recorded times and bests in both game modes. Other characters are kept."] = "Cancella tempi e record di questo personaggio in entrambe le modalità. Conserva gli altri personaggi.", ["Fill sample times (20h)"] = "Tempi di prova (20 ore)", ["Fill every level with temporary 20-hour times. New records replace the samples; existing history is not overwritten."] = "Riempie ogni livello con tempi temporanei di 20 ore. I nuovi record sostituiscono gli esempi senza sovrascrivere la cronologia esistente.", ["Clear sample history"] = "Cancella cronologia di prova", ["Remove the temporary sample times and show real records again."] = "Rimuove i tempi temporanei e mostra di nuovo i dati reali.", ["Only characters with recorded level times are listed. Missing levels are shown as a dash."] = "Sono elencati solo i personaggi con tempi di livello registrati. I livelli mancanti mostrano un trattino.", ["Sample history (not saved)"] = "Cronologia di prova (non salvata)", ["Recorded: %d / %d"] = "Registrati: %d / %d", ["Total: %s"] = "Totale: %s", ["Recorded time"] = "Tempo registrato", ["Personal best"] = "Record personale", ["Account best"] = "Record dell’account", ["Review recorded level times and your best times across characters. Hover a row to see which character set the personal best."] = "Consulta i tempi registrati e i tuoi record tra tutti i personaggi. Passa su una riga per vedere quale personaggio ha stabilito il record personale." } end)

-- Configurable milestone intervals.
RegisterLocaleBuilder("itIT", function() return { ["Milestone interval"] = "Intervallo traguardi", ["Every 5 levels"] = "Ogni 5 livelli", ["Every 10 levels"] = "Ogni 10 livelli", ["Every 20 levels"] = "Ogni 20 livelli", ["Choose how often milestone animations and screenshots trigger. Max-level animations use their own toggle."] = "Scegli la frequenza delle animazioni e delle schermate dei traguardi. Le animazioni del livello massimo hanno un’opzione separata.", ["Add celebration effects at the selected milestone interval."] = "Aggiunge effetti ai traguardi selezionati.", ["Celebrate the selected milestone interval with portrait anticipation, brighter accents and extra stat effects. Classic Mode disables this flair."] = "Festeggia i traguardi selezionati con anticipazione del ritratto, accenti più luminosi ed effetti delle statistiche. La modalità classica disattiva questi effetti." } end)

-- Recovery instructions for popup, audio and profile-sharing failures.
RegisterLocaleBuilder("itIT", function() return { ["Could not prepare the level-up popup. Try /reload. If it happens again, report this error: %s"] = "Impossibile preparare la finestra del livello. Prova /reload. Se ricapita, segnala questo errore: %s", ["Could not play the selected sound. Choose another sound in Options > Sound. Details: %s"] = "Impossibile riprodurre il suono scelto. Scegline un altro in Opzioni > Suono. Dettagli: %s", ["The level-up popup could not be shown. Try /reload. If it happens again, report the error above."] = "Impossibile mostrare la finestra del livello. Prova /reload. Se ricapita, segnala l’errore qui sopra.", ["Paste the complete GLU profile export, then try again."] = "Incolla l’esportazione completa del profilo GLU e riprova.", ["Export the profile again from an up-to-date GLU installation."] = "Esporta di nuovo il profilo da un’installazione aggiornata di GLU." } end)
RegisterLocaleBuilder("itIT", function() return { ["Ability Cost Size"] = "Dimensione del costo delle abilità", ["Adjust the size of ability prices for the current layout."] = "Regola la dimensione del prezzo delle abilità nella disposizione attuale." } end)
RegisterLocaleBuilder("itIT", function() return { ["Learning cost: %s"] = "Costo di apprendimento: %s", ["%d abilities"] = "%d abilità", ["Show a test popup without changing level history. Right-click to choose the number of abilities."] = "Mostra un’anteprima senza modificare la cronologia. Fai clic destro per scegliere il numero di abilità." } end)
RegisterLocaleBuilder("itIT", function() return { ["Show prices in tooltips"] = "Mostra i prezzi nei suggerimenti", ["Show full learning costs when hovering over abilities."] = "Mostra il costo completo al passaggio sulle abilità." } end)
RegisterLocaleBuilder("itIT", function() return { ["Special Thanks"] = "Ringraziamenti speciali" } end)
RegisterLocaleBuilder("itIT", function() return {
    ["Stat capture failed: Expected stat changes were still missing after retrying."] = "Acquisizione delle statistiche non riuscita: Le variazioni attese mancavano ancora dopo vari tentativi.",
    ["3D Portrait render failed: The player model did not load in time."] = "Visualizzazione del ritratto 3D non riuscita: Il modello del personaggio non si è caricato in tempo.",
    ["3D Portrait render failed: Could not assign the player model."] = "Visualizzazione del ritratto 3D non riuscita: Impossibile assegnare il modello del personaggio.",
} end)
RegisterLocaleBuilder("itIT", function() return { ["Theme sound"] = "Suono del tema" } end)
RegisterLocaleBuilder("itIT", function() return {
    ["Idle motes sound"] = "Suono delle particelle ambientali",
    ["Fireworks sound"] = "Suono dei fuochi d’artificio",
    ["Fade-in sound"] = "Suono della dissolvenza in entrata",
    ["Fade-out sound"] = "Suono della dissolvenza in uscita",
    ["Enter a WoW sound file ID to override this cue. Enter 0 to clear the override."] = "Inserisci l’ID di un file audio di WoW per sostituire questo suono. Inserisci 0 per annullare la sostituzione.",
} end)
RegisterLocaleBuilder("itIT", function() return {
    ["Use Theme Sounds"] = "Usa i suoni del tema",
    ["Play the theme's animation sounds without changing your level-up sound."] = "Riproduce i suoni delle animazioni del tema senza cambiare il suono dell’avanzamento di livello.",
    ["Class-coloured portrait background"] = "Sfondo del ritratto con colore di classe",
    ["Fill the background behind the 3D player portrait with your class colour."] = "Colora lo sfondo dietro il ritratto 3D del personaggio con il colore della tua classe.",
} end)
RegisterLocaleBuilder("itIT", function() return { ["Stat glint sound"] = "Suono del bagliore delle statistiche" } end)
RegisterLocaleBuilder("itIT", function() return { ["Screenshot every level"] = "Schermata a ogni livello", ["Take a screenshot after every real level-up."] = "Cattura una schermata dopo ogni aumento di livello effettivo.", ["Could not save the level-up screenshot."] = "Impossibile salvare la schermata dell’aumento di livello." } end)

-- Core stat names and shared option values.
RegisterLocaleBuilder("itIT", function() return {
    ["Strength"] = "Forza", ["Agility"] = "Agilità", ["Stamina"] = "Tempra", ["Intellect"] = "Intelletto", ["Spirit"] = "Spirito",
    ["Level"] = "Livello",
    ["Health"] = "Salute", ["Mana"] = "Mana", ["Default"] = "Predefinito", ["%d pt"] = "%d pt",
    ["Rage"] = "Rabbia", ["Energy"] = "Energia", ["Focus"] = "Focus", ["Runic Power"] = "Potenza runica", ["Power"] = "Risorsa",
} end)

-- Debug reports stay available to players with debug mode off.
RegisterLocaleBuilder("itIT", function() return {
    ["%s error has occurred, please type /glu debugreport and send the information to me!"] = "Si è verificato un errore (%s). Digita /glu debugreport e inviami il rapporto!",
    ["Debug report"] = "Rapporto di debug",
    ["No GnomeLevelUp errors have been recorded."] = "Non sono stati registrati errori di GnomeLevelUp.",
    ["Stat capture"] = "Acquisizione delle statistiche",
    ["3D portrait rendering"] = "Rendering del ritratto 3D",
    ["Level-up popup"] = "Finestra di aumento di livello",
    ["Screenshot"] = "Screenshot",
} end)

-- Complete trainer price reporting and clearing saved reports.
RegisterLocaleBuilder("itIT", function() return {
    ["Complete trainer reporting"] = "Rapporti completi degli istruttori",
    ["Record every readable class trainer price while debug mode is enabled. Export the offered prices with /glu trainerreport."] = "Registra tutti i prezzi leggibili degli istruttori di classe in modalità debug. Esporta i prezzi offerti con /glu trainerreport.",
    ["Clear all"] = "Cancella tutto",
    ["Weather motes"] = "Particelle meteo",
    ["Match the current weather behind the popup. Replaces Background motes and adds low haze in heavy rain, snow or sandstorms."] = "Riproduce il meteo attuale dietro la finestra. Sostituisce le particelle di sfondo e aggiunge foschia in basso con pioggia intensa, neve intensa o tempeste di sabbia.",
    ["Show level timeline"] = "Mostra la linea dei livelli",
    ["Timeline skills per level"] = "Abilità per livello",
    ["Pin level-up popup"] = "Fissa la finestra del passaggio di livello",
    ["Unpin level-up popup"] = "Sblocca la finestra del passaggio di livello",
    ["Preview paused by Options."] = "Anteprima sospesa dalle opzioni.",
    ["Look ahead for timeline abilities"] = "Anticipa le abilità sulla cronologia",
    ["Timeline Steps"] = "Livelli sulla cronologia",
    ["Timeline opacity"] = "Opacità della linea",
    ["Timeline colour"] = "Colore della linea",
    ["Use class colour for timeline"] = "Usa il colore di classe per la linea",
    ["Show progress between levels and upcoming abilities below the popup."] = "Mostra i progressi tra i livelli e le prossime abilità sotto la finestra.",
    ["Set how many ability icons to show at each timeline marker."] = "Imposta il numero di icone delle abilità per indicatore.",
    ["If the last timeline level has no abilities, show the next level with unlocks beneath it."] = "Se l’ultimo livello della cronologia non ha abilità, mostra sotto di esso il prossimo livello che ne sblocca.",
    ["Choose how many levels are visible on the timeline."] = "Scegli quanti livelli mostrare sulla cronologia.",
    ["Adjust the opacity of the timeline below the popup."] = "Regola l’opacità della linea sotto la finestra.",
    ["Choose a custom colour for the timeline."] = "Scegli un colore personalizzato per la linea.",
    ["Use your class colour for the timeline."] = "Usa il colore della tua classe per la linea.",
} end)

RegisterLocaleBuilder("itIT", function() return { ["Reset debug settings"] = "Ripristina impostazioni di debug" } end)

RegisterLocaleBuilder("itIT", function() return { ["Force 2D portraits in Druid forms"] = "Forza ritratti 2D nelle forme del druido", ["Use a 2D portrait while transformed and restore the selected portrait when leaving form."] = "Usa un ritratto 2D durante la trasformazione e ripristina il ritratto selezionato quando termina." } end)

RegisterLocaleBuilder("itIT", function() return { ["Show saved Beast Training skills"] = "Mostra abilità di addestramento salvate", ["Experimental feature; may cause issues. Show unlearned skills from your current pet's saved Beast Training list. Open Beast Training to refresh it; saved availability may be out of date and newly available skills may be missing."] = "Funzione sperimentale; può causare problemi. Mostra le abilità non apprese nell’elenco di addestramento salvato della mascotte attuale. Apri Addestramento bestie per aggiornarlo; la disponibilità potrebbe essere obsoleta e potrebbero mancare nuove abilità." } end)

RegisterLocaleBuilder("itIT", function() return { ["Restore Debug tuning, including saved portrait adjustments, particles, sound overrides and texture adjustments. Recorded times and reports are kept. Debug mode stays enabled."] = "Ripristina le impostazioni di debug, comprese le modifiche salvate a ritratti, particelle, suoni e texture. Tempi e rapporti vengono conservati. La modalità debug resta attiva." } end)

RegisterLocaleBuilder("itIT", function() return { ["Saved Beast Training"] = "Addestramento bestie salvato", ["Last refreshed: %s"] = "Ultimo aggiornamento: %s", ["Last refreshed: unknown"] = "Ultimo aggiornamento: sconosciuto", ["Open Beast Training to refresh this list."] = "Apri Addestramento bestie per aggiornare questo elenco." } end)

RegisterLocaleBuilder("itIT", function() return { ["Total played: %s"] = "Tempo totale giocato: %s" } end)

RegisterLocaleBuilder("itIT", function() return {
    ["General"] = "Generale",
    ["Layout"] = "Disposizione",
    ["3D portrait controls"] = "Controlli del ritratto 3D",
    ["Level timeline"] = "Cronologia dei livelli",
    ["Effects"] = "Effetti",
    ["Controls"] = "Comandi",
    ["Screenshots"] = "Schermate",
    ["Costs"] = "Costi",
    ["Filters"] = "Filtri",
    ["Particles"] = "Particelle",
    ["Reports"] = "Segnalazioni",
    ["Records"] = "Record",
    ["Expand or collapse this section."] = "Espandi o comprimi questa sezione.",
} end)

RegisterLocaleBuilder("itIT", function() return {
    ["Separate settings for each Druid form"] = "Impostazioni separate per ogni forma del Druido",
    ["Save separate 3D portrait adjustments for each Druid form on this character. Disable forced 2D portraits to use this option."] = "Salva impostazioni del ritratto 3D separate per ogni forma del Druido di questo personaggio. Disattiva i ritratti 2D forzati per usare questa opzione.",
} end)

RegisterLocaleBuilder("itIT", function() return { ["%d skills left to train"] = "%d abilità ancora da apprendere" } end)

RegisterLocaleBuilder("itIT", function() return {
    ["Show untrained skill count"] = "Mostra il numero di abilità da apprendere",
    ["Show remaining class training on the minimap button. Counts above nine display as 9+."] = "Mostra le abilità di classe da apprendere sul pulsante della minimappa. I numeri superiori a nove appaiono come 9+.",
} end)

RegisterLocaleBuilder("itIT", function() return { ["Theme and layout"] = "Tema e disposizione" } end)

RegisterLocaleBuilder("itIT", function() return {
    ["Click to reveal abilities"] = "Clicca per rivelare le abilità",
    ["Click to reveal this ability"] = "Clicca per rivelare questa abilità",
    ["Hide abilities in boxes until clicked, with a bigger reveal for new skills. Keeps the popup open until all boxes are revealed. Unavailable with click-through enabled."] = "Nasconde le abilità nei forzieri fino al clic, con un effetto maggiore per quelle nuove. La finestra resta aperta finché tutti i forzieri sono rivelati. Non disponibile quando i clic attraversano la finestra.",
} end)

RegisterLocaleBuilder("itIT", function() return {
    ["Mouseover to reveal abilities"] = "Rivela le abilità al passaggio del mouse",
    ["Hide abilities in boxes and play their reveal when the mouse moves over them. Keeps the popup open until all boxes are revealed. Unavailable with click-through enabled."] = "Nasconde le abilità nei forzieri e avvia la rivelazione al passaggio del mouse. La finestra resta aperta finché tutti i forzieri sono rivelati. Non disponibile quando i clic attraversano la finestra.",
} end)

RegisterLocaleBuilder("itIT", function() return {
    ["Reveal new skill sound"] = "Suono di rivelazione di una nuova abilità",
    ["Reveal new rank sound"] = "Suono di rivelazione di un nuovo grado",
} end)

RegisterLocaleBuilder("itIT", function() return {
    ["Enter one or more WoW sound file IDs, separated by commas. A random sound plays each time. Enter 0 to clear the override."] = "Inserisci uno o più ID di file audio di WoW separati da virgole. Ogni volta verrà riprodotto un suono casuale. Inserisci 0 per rimuovere la sostituzione.",
} end)

RegisterLocaleBuilder("itIT", function() return {
    ["Use GLU Sounds"] = "Usa i suoni di GLU",
    ["Play GLU's animation sounds without changing your level-up sound."] = "Riproduce i suoni delle animazioni di GLU senza cambiare il suono del passaggio di livello.",
} end)

RegisterLocaleBuilder("itIT", function() return { ["Unrevealed ability"] = "Abilità non rivelata" } end)

RegisterLocaleBuilder("itIT", function() return {
    ["Effect volume"] = "Volume effetti",
    ["Reveal volume"] = "Volume rivelazioni",
    ["Adjust GLU's built-in effects. Custom files and theme sounds use their own volume."] = "Regola il volume degli effetti integrati di GLU. I file personalizzati e i suoni dei temi usano il proprio volume.",
    ["Adjust GLU's built-in ability reveal sounds. Custom files and theme sounds use their own volume."] = "Regola il volume dei suoni integrati di GLU per la rivelazione delle abilità. I file personalizzati e i suoni dei temi usano il proprio volume.",
} end)

RegisterLocaleBuilder("itIT", function() return {
    ["Gentler effects"] = "Effetti più delicati",
    ["Screenshot personal bests"] = "Cattura record personali",
    ["Screenshot guild records"] = "Cattura record di gilda",
    ["Soften bright flashes and reduce sparkles while keeping movement and ability reveals. Your individual effect settings are preserved."] = "Attenua i lampi luminosi e riduce le scintille mantenendo i movimenti e le rivelazioni delle abilità. Conserva le impostazioni dei singoli effetti.",
    ["Capture a screenshot when you beat a personal level time or full-run record. Previews and replays are excluded."] = "Cattura una schermata quando superi un record personale di livello o del percorso completo. Anteprime e ripetizioni sono escluse.",
    ["Capture a screenshot when you set a guild level time or full-run record. Previews and replays are excluded."] = "Cattura una schermata quando stabilisci un record di gilda di livello o del percorso completo. Anteprime e ripetizioni sono escluse.",
} end)

RegisterLocaleBuilder("itIT", function() return {
    ["  /glu test [level] - preview a level-up, with milestone or max-level effects when applicable"] = "  /glu test [level] - mostra un'anteprima dell'aumento di livello, con gli effetti per traguardi o livello massimo se appropriati",
    ["  /glu test count <1-30> - preview a chosen number of sample abilities"] = "  /glu test count <1-30> - mostra un numero scelto di abilità di esempio",
    ["  /glu test <max level> <personal|guild|both> [level|all] - preview full-run/final-level records (debug mode)"] = "  /glu test <max level> <personal|guild|both> [level|all] - mostra i record del percorso completo e dell'ultimo livello (modalità debug)",
    ["  /glu testlevels <from> <to> [1-30] - preview combined level gains (debug mode)"] = "  /glu testlevels <from> <to> [1-30] - mostra più livelli guadagnati insieme (modalità debug)",
    ["  /glu options       - open the settings page (also under Options > AddOns)"] = "  /glu options       - apri le impostazioni (anche in Opzioni > AddOns)",
    ["  /glu sound         - toggle the level-up sound"] = "  /glu sound         - attiva o disattiva il suono dell'aumento di livello",
    ["  /glu duration N    - set how long the screen stays up (seconds)"] = "  /glu duration N    - imposta per quanti secondi viene mostrata la finestra",
    ["  /glu mode <x>      - use retail/forever training data, or auto-detect"] = "  /glu mode <x>      - usa i dati degli istruttori Retail/Forever o il rilevamento automatico",
    ["  /glu scan          - toggle auto-saving trainer data when you visit a trainer"] = "  /glu scan          - attiva o disattiva il salvataggio automatico dei dati quando visiti un istruttore",
    ["  /glu scanprof      - toggle including profession trainers in that scan"] = "  /glu scanprof      - includi o escludi gli istruttori di professione da questa scansione",
    ["  /glu trainerreport - export observed trainer catalogue changes"] = "  /glu trainerreport - esporta le modifiche osservate nel catalogo degli istruttori",
    ["  /glu trainerreport clear - clear saved change reports"] = "  /glu trainerreport clear - cancella i rapporti delle modifiche salvati",
    ["  /glu cleartraining - wipe all scanned trainer data (fixes old bad/duplicate entries)"] = "  /glu cleartraining - cancella tutti i dati degli istruttori rilevati, comprese le voci errate o duplicate",
    ["  /glu debug [on|off] - enable or disable debug commands (off by default)"] = "  /glu debug [on|off] - attiva o disattiva i comandi di debug (disattivati per impostazione predefinita)",
    ["  /glu dumptraining - print cached skills and learned status"] = "  /glu dumptraining - mostra le abilità in cache e il loro stato di apprendimento",
    ["  /glu dumpskills    - print Skills-tab, equipped, and trainable weapon data"] = "  /glu dumpskills    - mostra i dati della scheda Abilità, delle armi equipaggiate e delle armi apprendibili",
    ["  /glu testtrainer   - print the current unlearned skill list"] = "  /glu testtrainer   - mostra l'elenco attuale delle abilità non apprese",
    ["  /glu debugtime <new|slower|best|guild> - preview personal or guild time records (debug mode)"] = "  /glu debugtime <new|slower|best|guild> - mostra i record di tempo personali o di gilda (modalità debug)",
    ["  /glu debugportrait <info|delay|fail|unmasked|cat|bear|moonkin|travel|aquatic|tree> [nightelf|skyborne|tauren] - test 3D portraits and Druid forms (debug mode)"] = "  /glu debugportrait <info|delay|fail|unmasked|cat|bear|moonkin|travel|aquatic|tree> [nightelf|skyborne|tauren] - prova i ritratti 3D e le forme del druido (modalità debug)",
    ["  /glu debugstats <old> <new> | reset - exact Strength totals, randomized remaining stats (debug mode)"] = "  /glu debugstats <old> <new> | reset - mostra valori esatti di Forza e altre statistiche casuali (modalità debug)",
    ["  /glu debugmilestone <1-1000> | reset - save a custom milestone interval (active in debug mode)"] = "  /glu debugmilestone <1-1000> | reset - salva un intervallo personalizzato dei traguardi, attivo in modalità debug",
    ["  /glu debugweather <0-4> <0-1> - preview rain (1), snow (2), sandstorm (3), or no effect (0 and 4) in debug mode"] = "  /glu debugweather <0-4> <0-1> - mostra pioggia (1), neve (2), tempesta di sabbia (3) o nessun effetto (0 e 4) in modalità debug",
    ["  /glu resettimers - clear this character's recorded level timers and best times"] = "  /glu resettimers - cancella i tempi per livello e i record personali di questo personaggio",
    ["  /glu memory        - print current addon memory usage"] = "  /glu memory        - mostra l'utilizzo attuale di memoria dell'addon",
    ["  /glu debugreport   - open a copyable report of recent addon errors"] = "  /glu debugreport   - apri un rapporto copiabile degli errori recenti dell'addon",
    ["  /glu perf reset    - clear performance counters"] = "  /glu perf reset    - azzera i contatori delle prestazioni",
    ["  /glu combat        - toggle waiting for combat to end before showing"] = "  /glu combat        - attiva o disattiva l'attesa della fine del combattimento prima della visualizzazione",
    ["Duration set to %ds."] = "Durata impostata a %ds.",
    ["Current duration is %ds. Use /glu duration <seconds>."] = "Durata attuale: %ds. Usa /glu duration <seconds>.",
    ["Mode set to %s (currently resolves to \"%s\")."] = "Modalità impostata su %s (attualmente rilevata: \"%s\").",
    ["Current mode is \"%s\" (resolves to \"%s\"). Use /glu mode <retail|forever|auto>."] = "Modalità attuale: \"%s\" (rilevata: \"%s\"). Usa /glu mode <retail|forever|auto>.",
    ["Cleared all scanned trainer data. Visit a trainer again to re-scan it."] = "Tutti i dati degli istruttori rilevati sono stati cancellati. Visita un istruttore per rilevarli di nuovo.",
    ["Commands:"] = "Comandi:",
} end)

RegisterLocaleBuilder("itIT", function() return {
} end)

RegisterLocaleBuilder("itIT", function() return {
    ["Adjust GLU's built-in effects. The slider previews a GLU sound. Custom files and theme sounds use their own volume."] = "Regola il volume degli effetti integrati di GLU. I file personalizzati e i suoni dei temi usano il proprio volume. Il cursore riproduce un suono di GLU in anteprima.",
    ["Adjust GLU's built-in ability reveal sounds. The slider previews a GLU sound. Custom files and theme sounds use their own volume."] = "Regola il volume dei suoni integrati di GLU per la rivelazione delle abilità. I file personalizzati e i suoni dei temi usano il proprio volume. Il cursore riproduce un suono di GLU in anteprima.",
} end)

RegisterLocaleBuilder("itIT", function() return {
    ["Enable \"%s\" to use this option."] = "Attiva \"%s\" per usare questa opzione.",
    ["Disable \"%s\" to use this option."] = "Disattiva \"%s\" per usare questa opzione.",
    ["This option is only available to Hunters."] = "Questa opzione è disponibile solo per i Cacciatori.",
    ["This option is only available to Warlocks."] = "Questa opzione è disponibile solo per gli Stregoni.",
    ["This option is only available to Druids."] = "Questa opzione è disponibile solo per i Druidi.",
    ["Trainer options are only available in WoW: Forever."] = "Le opzioni degli istruttori sono disponibili solo in WoW: Forever.",
    ["Select a textured theme to use this option."] = "Seleziona un tema con texture per usare questa opzione.",
    ["Select a custom theme pack to use its sounds."] = "Seleziona un pacchetto tema personalizzato per usarne i suoni.",
    ["Select a portrait ring to change its hue."] = "Seleziona un anello del ritratto per cambiarne la tonalità.",
    ["Select \"No portrait ring\" to change the portrait border colour."] = "Seleziona \"Nessun anello del ritratto\" per cambiare il colore del bordo del ritratto.",
    ["This client does not provide weather information."] = "Questo client non fornisce informazioni meteo.",
    ["Bundled trainer data is already available. Enable debug mode to capture trainer data."] = "I dati degli istruttori sono già inclusi. Attiva la modalità debug per acquisire dati degli istruttori.",
    ["Choose a replacement level-up sound to use this option."] = "Scegli un suono sostitutivo per il passaggio di livello per usare questa opzione.",
    ["This client does not support separate sound volume controls."] = "Questo client non supporta controlli separati del volume dei suoni.",
    ["The selected sound uses game or theme volume and cannot be adjusted here."] = "Il suono selezionato usa il volume del gioco o del tema e non può essere regolato qui.",
    ["Select a profile other than Default to rename or delete it."] = "Seleziona un profilo diverso da quello predefinito per rinominarlo o eliminarlo.",
    ["Select a character with recorded level times first."] = "Seleziona prima un personaggio con tempi di livello registrati.",
    ["Select Player 3D portrait to use this option."] = "Seleziona il ritratto 3D del giocatore per usare questa opzione.",
} end)

RegisterLocaleBuilder("itIT", function() return {
    ["Enabling this turns off \"%s\"."] = "Attivando questa opzione, \"%s\" viene disattivata.",
    ["Enabling this turns off \"%s\" and \"%s\"."] = "Attivando questa opzione, \"%s\" e \"%s\" vengono disattivate.",
} end)

RegisterLocaleBuilder("itIT", function() return {
    ["Ability filter"] = "Filtro abilità",
    ["No filter"] = "Nessun filtro",
    ["This level only"] = "Solo questo livello",
    ["Latest rank only"] = "Solo il grado più alto",
    ["Choose one filter for the abilities shown in the popup."] = "Scegli un filtro per le abilità mostrate nella finestra.",
    ["Show all available abilities without a level or rank filter."] = "Mostra tutte le abilità disponibili senza filtri di livello o grado.",
    ["Temporarily disabled by \"%s\". Your saved setting returns when it is turned off."] = "Temporaneamente disattivato da \"%s\". La tua impostazione verrà ripristinata quando disattivi questa opzione.",
    ["Using a 2D portrait while in Druid form. Your 3D portrait selection and adjustments are kept."] = "Nelle forme del Druido viene usato un ritratto 2D. La selezione del ritratto 3D e le sue regolazioni vengono conservate.",
    ["%s (temporarily overridden)"] = "%s (temporaneamente sostituito)",
} end)

RegisterLocaleBuilder("itIT", function() return {
    ["Adjust supported GLU and theme effects. Previews use the active sound source; audio files use game volume."] = "Regola gli effetti supportati di GLU e del tema. L’anteprima usa la sorgente audio attiva; i file audio usano il volume del gioco.",
    ["Adjust supported GLU and theme ability reveal sounds. Previews use the active sound source; audio files use game volume."] = "Regola i suoni supportati di rivelazione delle abilità di GLU e del tema. L’anteprima usa la sorgente audio attiva; i file audio usano il volume del gioco.",
    ["The selected sounds are audio files and use the game's volume settings."] = "I suoni selezionati sono file audio e usano le impostazioni del volume del gioco.",
    ["Enable \"Use GLU Sounds\" or \"Use Theme Sounds\" to use this option."] = "Attiva \"Usa suoni GLU\" o \"Usa suoni del tema\" per usare questa opzione.",
    ["No sounds are enabled for this group."] = "Nessun suono è attivo per questo gruppo.",
    ["Only some selected sounds support volume adjustment. Audio files keep using game volume."] = "Solo alcuni dei suoni selezionati supportano la regolazione del volume. I file audio continuano a usare il volume del gioco.",
} end)

RegisterLocaleBuilder("itIT", function() return {
    ["Right-click to reveal all remaining abilities."] = "Clic destro per rivelare tutte le abilità rimanenti.",
    ["%s: Reveal this ability"] = "%s: Rivela questa abilità",
    ["%s: Reveal all abilities"] = "%s: Rivela tutte le abilità",
} end)

RegisterLocaleBuilder("itIT", function() return {
    ["Sound name"] = "Nome del suono",
    ["Add"] = "Aggiungi",
    ["Enter a name for this sound, then press +."] = "Inserisci un nome per questo suono, poi premi +.",
    ["Save this sound in the Sound dropdown for all characters. Reuse a name to update its sound."] = "Salva questo suono nel menu Suono per tutti i personaggi. Riutilizza un nome per aggiornare il suono associato.",
    ["Enter a sound name and a valid audio path, SoundKit ID or FileDataID first."] = "Inserisci prima un nome e un percorso audio, un ID SoundKit o un FileDataID valido.",
} end)

RegisterLocaleBuilder("itIT", function() return {
    ["Remove saved sound"] = "Rimuovi suono salvato",
    ["Remove the selected user-added sound from the dropdown. The audio file is kept."] = "Rimuove dal menu il suono aggiunto dall'utente selezionato. Il file audio viene conservato.",
    ["Select a user-added sound to remove it from the list."] = "Seleziona un suono aggiunto dall'utente per rimuoverlo dall'elenco.",
    ["You %s restart World of Warcraft once your sounds have been registered."] = "%s riavviare World of Warcraft dopo aver registrato i tuoi suoni.",
} end)

RegisterLocaleBuilder("itIT", function() return {
    ["You can also use %s or %s, for example %s or %s, this does not require a restart."] = "Puoi anche usare %s o %s, ad esempio %s o %s. Questo non richiede un riavvio.",
    ["must"] = "Devi",
} end)
