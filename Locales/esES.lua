local _, ns = ...
local RegisterLocaleBuilder = ns.RegisterLocaleBuilder

-- esES: Español (España). English UI strings are the keys; keep format arguments unchanged.
-- Every new UI string needs an entry here and in the other non-English files.

-- Shared Spanish vocabulary; esMX layers its regional overrides on top.
function ns.BuildSpanishLocale() return {
    ["%s (recommended for gamepad)"] = "%s (recomendado para mando)",
    ["%s hue"] = "Tono: %s",
    ["%s rotation"] = "Rotación: %s",
    ["A to clear"] = "A para borrar",
    ["A to play"] = "A para reproducir",
    ["A to preview"] = "A para vista previa",
    ["A to print"] = "A para mostrar",
    ["A to reset"] = "A para restablecer",
    ["A trainer rescan is required."] = "Es necesario volver a registrar los datos de un instructor.",
    ["Abilities"] = "Facultades",
    ["Abilities header"] = "Encabezado de facultades",
    ["Ability icon border"] = "Borde de iconos de facultades",
    ["Adjust"] = "Ajustar",
    ["Alarm Clock"] = "Despertador",
    ["Alliance"] = "Alianza",
    ["Alliance ring"] = "Aro de la Alianza",
    ["Allow click-through"] = "Dejar pasar los clics",
    ["Alternate"] = "Alternar",
    ["Ambience"] = "Ambiente",
    ["Animation"] = "Animación",
    ["Animation speed"] = "Velocidad de animación",
    ["Appearance"] = "Apariencia",
    ["Auction Window Open"] = "Abrir casa de subastas",
    ["Auto (below preview)"] = "Auto (debajo de la vista previa)",
    ["Auto Detect"] = "Detección automática",
    ["Automatically save trainer data"] = "Guardar datos automáticamente",
    ["Background"] = "Fondo",
    ["Background hue"] = "Tono del fondo",
    ["Background opacity"] = "Opacidad del fondo",
    ["Background texture"] = "Textura del fondo",
    ["Black Metal"] = "Metal negro",
    ["Bloodlord Mandokir"] = "Señor sangriento Mandokir",
    ["Bottom edge"] = "borde inferior",
    ["Bottom-left corner"] = "esquina inferior izquierda",
    ["Bottom-right corner"] = "esquina inferior derecha",
    ["by %s"] = "por %s",
    ["Cache Status"] = "Estado de la caché",
    ["Cache status unavailable."] = "Estado de la caché no disponible.",
    ["Center"] = "centro",
    ["Changes apply after reloading the UI."] = "Los cambios se aplican al recargar la interfaz.",
    ["Class icon"] = "Icono de clase",
    ["Clear trainer cache"] = "Borrar caché de instructores",
    ["Click to open options"] = "Haz clic para abrir opciones",
    ["Close"] = "Cerrar",
    ["Colors"] = "Colores",
    ["Compact Layout"] = "Diseño compacto",
    ["Controller glyphs"] = "Iconos de botones del mando",
    ["Controller menu frame strata"] = "Capa de visualización del menú del mando",
    ["Copper ring"] = "Aro de cobre",
    ["Custom"] = "Personalizado",
    ["Custom sound"] = "Sonido personalizado",
    ["Custom sound file"] = "Archivo de sonido personalizado",
    ["Debug"] = "Depuración",
    ["Default font"] = "Fuente predeterminada",
    ["Dialog"] = "Diálogo",
    ["Display duration"] = "Duración en pantalla",
    ["Don't show until combat ends"] = "Mostrar al terminar el combate",
    ["Drag to move"] = "Arrastra para mover",
    ["Enable addon"] = "Activar addon",
    ["Enable debug commands"] = "Activar comandos de depuración",
    ["Equal-width stat text"] = "Igualar ancho del texto de estadísticas",
    ["Fill"] = "Rellenar",
    ["Filter grimoires by active pet"] = "Grimorios de la mascota invocada",
    ["Flavor: %s\nClass: %s\nCached abilities: %d\nLast trainer: %s\nLast scan: %s\nSchema: %d%s"] = "Versión del juego: %s\nClase: %s\nFacultades en caché: %d\nÚltimo instructor: %s\nÚltimo registro: %s\nEsquema: %d%s",
    ["Flip H"] = "Invertir H",
    ["Flip V"] = "Invertir V",
    ["Font"] = "Fuente",
    ["Frame"] = "Marco",
    ["Frame hue"] = "Tono del marco",
    ["Frame strata"] = "Capa de visualización del marco",
    ["Fullscreen"] = "Pantalla completa",
    ["Fullscreen Dialog"] = "Diálogo a pantalla completa",
    ["GnomeLevelUp - Controller options"] = "GnomeLevelUp - Opciones del mando",
    ["Gnomeregan"] = "Gnomeregan",
    ["Hide Blizzard level-up toast"] = "Ocultar aviso de nivel de Blizzard",
    ["High"] = "Alta",
    ["Horde"] = "Horda",
    ["Horde ring"] = "Aro de la Horda",
    ["Ignore mouseover delay"] = "No retrasar cierre al pasar el ratón",
    ["Improved value"] = "Valor tras subir de nivel",
    ["Include profession trainers"] = "Incluir instructores de profesión",
    ["Language"] = "Idioma",
    ["Left"] = "Izquierda",
    ["Left edge"] = "borde izquierdo",
    ["Level %d"] = "Nivel %d",
    ["Level Up (default)"] = "Subida de nivel (predeterminado)",
    ["Level number"] = "Número de nivel",
    ["Lock Location"] = "Bloquear posición",
    ["Low"] = "Baja",
    ["Master"] = "Volumen general",
    ["Medium"] = "Media",
    ["Mode"] = "Modo",
    ["Modern"] = "Moderno",
    ["Move"] = "Mover",
    ["Music"] = "Música",
    ["Mute Blizzard level-up sound"] = "Silenciar sonido de nivel de Blizzard",
    ["Never"] = "Nunca",
    ["New trainer entries saved: %d (%s)."] = "Entradas nuevas guardadas: %d (instructor: %s).",
    ["No new skills this level"] = "Sin facultades nuevas a este nivel",
    ["No portrait ring"] = "Sin aro",
    ["No stat changes"] = "Sin cambios en las estadísticas",
    ["No trainer data for this class.\nVisit your class trainer."] = "Sin datos para esta clase.\nVisita a tu instructor de clase.",
    ["No unlearned skills available"] = "No hay facultades sin aprender",
    ["None"] = "Ninguno",
    ["Off"] = "Desactivado",
    ["On"] = "Activado",
    ["Hide rank upgrades"] = "Ocultar rangos superiores",
    ["Show new abilities"] = "Mostrar facultades nuevas",
    ["Show abilities, spell ranks, and training unlocks in the level-up popup and timeline."] = "Muestra facultades, rangos de hechizos y técnicas disponibles en el aviso de subida de nivel y en la cronología.",
    ["Only show the latest spell rank"] = "Mostrar solo el rango más alto",
    ["When several ranks of a spell are available, show only the highest unlearned rank."] = "Si hay varios rangos de un hechizo disponibles, se muestra solo el rango más alto que aún no has aprendido.",
    ["Only skills unlocked at this level"] = "Solo facultades desbloqueadas a este nivel",
    ["Open Controller Options"] = "Opciones del mando",
    ["Place your custom sound somewhere in your WoW directory, then input the location below. For example %s, then hit the %s button and restart WoW.\n\nCustom sounds must be in %s or %s format. Do not place it in your Addons folder or it may be deleted by the Curse Client."] = "Coloca tu sonido personalizado en algún lugar de tu carpeta de WoW e introduce su ruta debajo. Por ejemplo %s, después pulsa el botón %s y reinicia WoW.\n\nLos sonidos personalizados deben estar en formato %s o %s. No los coloques en la carpeta Addons, ya que el cliente Curse podría eliminarlos.",
    ["Play sound"] = "Reproducir",
    ["Play sound on level up"] = "Reproducir sonido al subir de nivel",
    ["Player portrait"] = "Retrato del jugador",
    ["Popup scale"] = "Escala del aviso de nivel",
    ["Portrait"] = "Retrato",
    ["Portrait border"] = "Borde del retrato",
    ["Portrait ring"] = "Aro del retrato",
    ["Portrait ring hue"] = "Tono del aro",
    ["Portrait ring offset X"] = "Desplazamiento X del aro",
    ["Portrait ring offset Y"] = "Desplazamiento Y del aro",
    ["Portrait ring scale"] = "Escala del aro",
    ["Preview Level-Up"] = "Vista previa del aviso",
    ["Print performance report"] = "Informe de rendimiento",
    ["Quest Complete"] = "Misión completada",
    ["Ready Check"] = "Comprobación de listos",
    ["Reduced motion"] = "Reducir animaciones",
    ["Refresh Cache Status"] = "Actualizar caché",
    ["Reload UI"] = "Recargar interfaz",
    ["Reset Appearance"] = "Restablecer apariencia",
    ["Reset all options"] = "Restablecer todas las opciones",
    ["Reset performance data"] = "Borrar mediciones",
    ["Reset to Defaults"] = "Valores por defecto",
    ["Right"] = "Derecha",
    ["Right edge"] = "borde derecho",
    ["Right-click to close"] = "Clic derecho para cerrar",
    ["Right-click to toggle the addon"] = "Clic derecho para activar o desactivar",
    ["Section divider"] = "Separador de secciones",
    ["Section padding"] = "Separación entre secciones",
    ["Select"] = "Seleccionar",
    ["Show Hunter pet abilities"] = "Facultades de mascotas de cazador",
    ["Show Warlock pet abilities"] = "Facultades de mascotas de brujo",
    ["Show all available grimoires"] = "Mostrar todos los grimorios disponibles",
    ["Show learning costs"] = "Mostrar costes de aprendizaje",
    ["Show minimap button"] = "Mostrar botón del minimapa",
    ["Show text shadows"] = "Sombra del texto",
    ["Show time played this level"] = "Mostrar tiempo para subir de nivel",
    ["Show unlearned weapon skills"] = "Habilidades con armas sin aprender",
    ["Skipped %d future skills without a readable required level."] = "Se han omitido %d facultades de niveles superiores cuyo nivel requerido no se pudo leer.",
    ["Slide direction"] = "Dirección del deslizamiento",
    ["Some options are not available in the controller menu."] = "Algunas opciones no están disponibles en el menú del mando.",
    ["Sound"] = "Sonido",
    ["Sound Effects"] = "Efectos de sonido",
    ["Sound channel"] = "Canal de sonido",
    ["Sound volume"] = "Volumen del sonido",
    ["Stat name / old value"] = "Estadística / valor anterior",
    ["Stats Gained"] = "Mejoras de estadísticas",
    ["Stats header"] = "Encabezado de estadísticas",
    ["Steel ring"] = "Aro de acero",
    ["Stretch"] = "Estirar",
    ["Suspend Preview"] = "Mantener vista previa",
    ["Tabs"] = "Pestañas",
    ["Text"] = "Texto",
    ["Textures"] = "Texturas",
    ["The level-up screen failed to display (see above). Please report this error."] = "No se pudo mostrar el aviso de nivel (ver arriba). Informa de este error.",
    ["Theme"] = "Tema",
    ["Tile"] = "Mosaico",
    ["Time to level: %dh %02dm"] = "Subida de nivel: %d h %02d min",
    ["Time to level: %dm %02ds"] = "Subida de nivel: %d min %02d s",
    ["Time to level: %ds"] = "Subida de nivel: %d s",
    ["Title"] = "Título",
    ["Tooltip (highest)"] = "Descripción emergente (superior)",
    ["Top edge"] = "borde superior",
    ["Top-left corner"] = "esquina superior izquierda",
    ["Top-right corner"] = "esquina superior derecha",
    ["Trainer Data"] = "Datos de instructores",
    ["Trainer data was updated. Visit your class trainer once to rescan skills and costs."] = "Se han actualizado los datos de los instructores. Visita a tu instructor de clase para registrar las facultades y sus costes de aprendizaje.",
    ["Use class colors"] = "Usar colores de clase",
    ["Use horizontal scrolling"] = "Activar desplazamiento horizontal",
    ["Version %s"] = "Versión %s",
    ["Grimoires"] = "Grimorios",
    ["Weapon skills: %s"] = "Habilidades con armas: %s",
    ["Wood Panel"] = "Panel de madera",
    ["addon %s"] = "addon %s",
    ["error:"] = "error:",
    ["this trainer"] = "este instructor",
    ["unknown"] = "desconocido",
} end
RegisterLocaleBuilder("esES", ns.BuildSpanishLocale)

-- Register the startup message before selecting the initial language.
-- Core applies the saved choice at ADDON_LOADED.
RegisterLocaleBuilder("esES", function() return {
    ["Reset tab"] = "Restablecer pestaña",
    ["Reset All"] = "Restablecer todo",
    ["Reset %s"] = "Restablecer %s",
    ["This tab has no settings to reset."] = "Esta pestaña no tiene ajustes que restablecer.",
    ["Search"] = "Buscar",
    ["Reset this tab"] = "Restablecer pestaña",
    ["No matching options."] = "No se encontraron opciones.",
    ["Clear the search to reset a tab."] = "Borra la búsqueda para restablecer una pestaña.",
    ["Restore this tab's defaults. Saved sounds, profiles, trainer data and recorded times are kept."] = "Restaura los valores predeterminados de esta pestaña. Se conservan los sonidos, perfiles, datos de instructores y tiempos guardados.",
    ["New Guild Record!"] = "¡Nuevo récord de hermandad!",
    ["Delete"] = "Eliminar",
    ["Unknown"] = "Desconocido",
    ["Local"] = "Local",
    ["Direct"] = "Directo",
    ["Relayed"] = "Retransmitido",
    ["Received from: %s"] = "Recibido de: %s",
    ["Received at: %s"] = "Recibido el: %s",
    ["Record source: %s"] = "Origen del récord: %s",
    ["Warning: You are about to remove this record for everyone online right now. This is not reversable."] = "Advertencia: vas a eliminar este récord para todos los usuarios conectados en este momento. Esta acción es irreversible.",
    ["Delete this record for all online users."] = "Eliminar este récord para todos los usuarios conectados.",

    ["Share level times with guild"] = "Compartir tiempos de nivel con la hermandad",
    ["Share completed level times with guild members using GLU and show guild records in Level History."] = "Comparte los tiempos de niveles completados con miembros de la hermandad que usan GLU y muestra sus récords en el historial de niveles.",
    ["Guild record"] = "Récord de hermandad",

    ["Welcome to GnomeLevelUp! As of 1.4.0 you no longer need to scan trainers manually, the list is pre-populated! Please report any issues you encounter to me on GitHub or Curseforge!"] = "¡Bienvenido a GnomeLevelUp! Desde la versión 1.4.0 ya no necesitas escanear los instructores manualmente: ¡la lista ya está incluida! ¡Comunícame cualquier problema que encuentres en GitHub o Curseforge!",
} end)

-- Trainer-change monitoring and report export.
RegisterLocaleBuilder("esES", function() return {
    ["Check trainer lists for catalogue changes"] = "Comprobar cambios en las listas de los instructores",
    ["Export trainer report"] = "Exportar informe de instructores",
    ["No trainer catalogue differences have been recorded."] = "No se han registrado diferencias con el catálogo de instructores.",
    ["After /reload or logout, send the saved file to the addon author on GitHub or Curseforge. It includes your GnomeLevelUp settings. Alternatively, copy the report-only JSON below."] = "Tras /reload o cerrar sesión, envía el archivo guardado al autor del addon en GitHub o Curseforge. Incluye tus ajustes de GnomeLevelUp. También puedes copiar el JSON de abajo, que contiene solo el informe.",
    ["A change in the trainer data has been detected, please type /glu trainerreport and submit the file to me!"] = "¡Se ha detectado un cambio en los datos de los instructores! ¡Escribe /glu trainerreport y envíame el archivo!",
    ["Report options: type %s to open the export window and copy report-only JSON."] = "Opciones del informe: escribe %s para abrir la ventana de exportación y copiar el JSON que contiene solo el informe.",
    ["Trainer reports cleared."] = "Informes de instructores borrados.",
    ["Saved report file after /reload or logout (inside your current WoW client folder): %s"] = "Archivo del informe tras /reload o cerrar sesión (dentro de la carpeta del cliente de WoW actual): %s",
    ["Report file: %s"] = "Archivo del informe: %s",
} end)

-- Level-up visual effects and ability classification.
RegisterLocaleBuilder("esES", function() return {
    ["Portrait pulse and starburst"] = "Pulso y destello del retrato",
    ["Highlight new abilities"] = "Resaltar nuevas facultades",
    ["Emphasize stat gains"] = "Destacar aumentos de estadísticas",
    ["New ability"] = "Nueva facultad",
    ["Current rank"] = "Rango actual",
    ["Rank upgrade"] = "Mejora de rango",
} end)

-- Optional texture effects, shared by both Animation menus.
RegisterLocaleBuilder("esES", function() return {
    ["Portrait sparks"] = "Chispas del retrato",
    ["Background embers"] = "Ascuas de fondo",
    ["Frame edge glow"] = "Resplandor del marco",
} end)

-- Debug-only particle tuning. Counts, size and peak opacity are independent.
RegisterLocaleBuilder("esES", function() return {
    ["Portrait mote count"] = "Motas del retrato : cantidad",
    ["Portrait mote size (%)"] = "Motas del retrato : tamaño (%)",
    ["Portrait mote opacity (%)"] = "Motas del retrato : opacidad (%)",
    ["Starburst mote count"] = "Motas del destello : cantidad",
    ["Starburst mote size (%)"] = "Motas del destello : tamaño (%)",
    ["Starburst mote opacity (%)"] = "Motas del destello : opacidad (%)",
    ["Background ember count"] = "Brasas del fondo : cantidad",
    ["Background ember size (%)"] = "Brasas del fondo : tamaño (%)",
    ["Background ember opacity (%)"] = "Brasas del fondo : opacidad (%)",
    ["Ability sparkle count"] = "Destellos de habilidad : cantidad",
    ["Ability sparkle size (%)"] = "Destellos de habilidad : tamaño (%)",
    ["Ability sparkle opacity (%)"] = "Destellos de habilidad : opacidad (%)",
} end)

-- Portrait settle, fixed-position stat counters and centre-out dividers.
RegisterLocaleBuilder("esES", function() return {
    ["Portrait and ring settle"] = "Asentar retrato y anillo",
    ["Reveal dividers"] = "Revelar separadores",
} end)
RegisterLocaleBuilder("esES", function() return { ["Animated Elements"] = "Elementos animados" } end)
RegisterLocaleBuilder("esES", function() return {
    ["Starburst opacity (%)"] = "Opacidad del destello radial (%)",
    ["Portrait pulse opacity (%)"] = "Opacidad del pulso del retrato (%)",
    ["Frame edge glow opacity (%)"] = "Opacidad del brillo del borde (%)",
} end)
RegisterLocaleBuilder("esES", function() return {
    ["Copy"] = "Copiar",
    ["Press Ctrl+C to copy. The field clears afterward."] = "Pulsa Ctrl+C para copiar. El campo se vaciará después.",
} end)

-- Profile controls and sharing messages.
RegisterLocaleBuilder("esES", function() return {
    ["Profile"] = "Perfil",
    ["Save per Character"] = "Guardar por personaje",
    ["Profile name"] = "Nombre del perfil",
    ["Create profile"] = "Crear perfil",
    ["Import / export"] = "Importar / exportar",
    ["Import profile"] = "Importar perfil",
    ["Export profile"] = "Exportar perfil",
    ["Changes are saved automatically."] = "Los cambios se guardan automáticamente.",
    ["Profile created."] = "Perfil creado.",
    ["Profile imported."] = "Perfil importado.",
    ["Invalid profile string or profile name."] = "Cadena o nombre de perfil no válidos.",
    ["Enter a unique profile name (up to 80 characters)."] = "Introduce un nombre de perfil único (hasta 80 caracteres).",
    ["Imported profile"] = "Perfil importado",
    ["Press Ctrl+C to copy."] = "Pulsa Ctrl+C para copiar.",
} end)

-- Profile-sharing window.
RegisterLocaleBuilder("esES", function() return {
    ["Profile name (optional)"] = "Nombre del perfil (opcional)",
    ["Invalid profile string."] = "Cadena de perfil no válida.",
    ["Invalid profile settings."] = "Ajustes del perfil no válidos.",
} end)

-- Profile management.
RegisterLocaleBuilder("esES", function() return {
    ["Rename profile"] = "Renombrar perfil",
    ["Delete profile"] = "Eliminar perfil",
    ["Profile renamed."] = "Perfil renombrado.",
    ["Profile deleted."] = "Perfil eliminado.",
    ["Default profile cannot be renamed or deleted."] = "El perfil Default no se puede renombrar ni eliminar.",
    ["Profile not found."] = "No se ha encontrado el perfil.",
    ["Profile limit reached (50)."] = "Se ha alcanzado el límite de perfiles (50).",
    ["Delete profile \"%s\"?"] = "¿Eliminar el perfil «%s»?",
    ["Cancel"] = "Cancelar",
    ["Manage profiles"] = "Gestionar perfiles",
} end)

-- First-run setup.
RegisterLocaleBuilder("esES", function() return {
    ["GLU First Time Setup"] = "GLU — Configuración inicial",
    ["Finish setup"] = "Finalizar configuración",
    ["Change these choices anytime in Options."] = "Puedes cambiar estas opciones en cualquier momento en Opciones.",
} end)

-- Setup shortcuts for pet training and motion.
RegisterLocaleBuilder("esES", function() return {
    ["Show pet skills"] = "Mostrar habilidades de mascotas",
    ["Enable animations"] = "Activar animaciones",
} end)

-- Setup heading.
RegisterLocaleBuilder("esES", function() return { ["Welcome to GnomeLevelUp!"] = "¡Bienvenido a GnomeLevelUp!" } end)

-- Decorative effects master switch.
RegisterLocaleBuilder("esES", function() return { ["Background animations"] = "Animaciones de fondo" } end)

-- Popup orientation, independent of Compact Layout.
RegisterLocaleBuilder("esES", function() return { ["Horizontal layout"] = "Diseño horizontal" } end)
RegisterLocaleBuilder("esES", function() return { ["Player 3D portrait"] = "Retrato 3D del jugador" } end)
RegisterLocaleBuilder("esES", function() return { ["3D model rotation (degrees)"] = "Rotación del modelo 3D (grados)", ["3D model depth"] = "Profundidad del modelo 3D", ["3D model horizontal position"] = "Posición horizontal del modelo 3D", ["3D model vertical position"] = "Posición vertical del modelo 3D", ["3D model scale (%)"] = "Escala del modelo 3D (%)" } end)
RegisterLocaleBuilder("esES", function() return { ["3D mask size (%)"] = "Tamaño de la máscara 3D (%)" } end)
RegisterLocaleBuilder("esES", function() return { ["3D viewport size (%)"] = "Tamaño del área de vista 3D (%)" } end)
RegisterLocaleBuilder("esES", function() return { ["Milestone Animations"] = "Animaciones de hito" } end)

-- Milestone firework debug tuning.
RegisterLocaleBuilder("esES", function() return { ["Firework size (%)"] = "Tamaño de los fuegos artificiales (%)", ["Firework opacity (%)"] = "Opacidad de los fuegos artificiales (%)" } end)

-- Non-Modern content inset debug control.
RegisterLocaleBuilder("esES", function() return { ["Frame inset (px)"] = "Margen del marco (px)" } end)

-- Optional popup finishing effects.
RegisterLocaleBuilder("esES", function() return { ["Portrait ring glint"] = "Destello del anillo del retrato", ["Closing animation"] = "Animación de cierre" } end)
RegisterLocaleBuilder("esES", function() return { ["Screenshot milestones"] = "Capturas de pantalla en hitos" } end)
RegisterLocaleBuilder("esES", function() return { ["Portrait motes"] = "Partículas del retrato", ["Background motes"] = "Partículas de fondo" } end)
RegisterLocaleBuilder("esES", function() return { ["3D Portraits may consume more memory."] = "Los retratos 3D pueden consumir más memoria." } end)

-- Retail stat preferences and abbreviated number units.
RegisterLocaleBuilder("esES", function() return {
    ["Shorten stat totals"] = "Abreviar los totales de estadísticas",
    ["Relevant stats only"] = "Solo estadísticas relevantes",
    ["%sk"] = "%sk", ["%sm"] = "%sM", ["%sb"] = "%s mil M",
} end)

-- Sound choices without an independent volume override.
RegisterLocaleBuilder("esES", function() return { ["Uses game volume"] = "Usa el volumen del juego" } end)

-- Personal-best level time comparison.
RegisterLocaleBuilder("esES", function() return {
    ["Show faster leveling times"] = "Mostrar nuevos récords al subir de nivel",
    ["Fastest level: %s"] = "Nuevo récord: %s",
    ["%dh %02dm %02ds"] = "%dh %02dmin %02ds", ["%dm %02ds"] = "%dmin %02ds", ["%ds"] = "%ds",
} end)

-- Max-level celebration and custom animation audio.
RegisterLocaleBuilder("esES", function() return {
    ["Max Level Celebration"] = "Celebración del nivel máximo",
    ["Time to max level: %s"] = "Tiempo hasta el nivel máximo: %s",
    ["%dd %02dh %02dm %02ds"] = "%dd %02dh %02dmin %02ds",
    ["Portrait impact sound"] = "Sonido del impacto del retrato",
    ["Starburst sound"] = "Sonido del destello del retrato",
} end)

-- Level-time clock and record replacement.
RegisterLocaleBuilder("esES", function() return {
    ["Time to Level: %s"] = "Tiempo para subir de nivel: %s",
    ["New fastest time!:"] = "¡Nuevo mejor tiempo!:",
    ["New fastest time!: %s"] = "¡Nuevo mejor tiempo!: %s",
} end)
RegisterLocaleBuilder("esES", function() return {
    ["Glint finishing spark"] = "Chispa final del destello",
    ["Portrait shine"] = "Brillo del retrato",
    ["Ring surges"] = "Descargas del anillo",
    ["Max-level portrait sparks"] = "Chispas del retrato al nivel máximo",
} end)
RegisterLocaleBuilder("esES", function() return {
    ["New Best Time!"] = "¡Nuevo mejor tiempo!",
    ["Fastest Time: %s"] = "Mejor tiempo: %s",
} end)
RegisterLocaleBuilder("esES", function() return {
    ["Abbreviate stat names"] = "Abreviar nombres de estadísticas",
} end)
RegisterLocaleBuilder("esES", function() return {
    ["%sM %sk"] = "%sM %sk",
    ["Recorded level timers and best times reset for this character."] = "Se han restablecido los tiempos de nivel y récords guardados de este personaje.",
} end)

-- Classic Mode and first-time setup descriptions.
RegisterLocaleBuilder("esES", function() return {
    ["Classic Mode"] = "Modo clásico",
    ["Choose the language used by GLU."] = "Elige el idioma de GLU.",
    ["Choose the popup background and frame style."] = "Elige el fondo y el marco de la ventana.",
    ["Arrange portrait, stats and abilities side by side."] = "Coloca el retrato, las estadísticas y las habilidades lado a lado.",
    ["Choose the artwork shown in the portrait ring."] = "Elige la imagen del retrato.",
    ["Show the level timer and celebrate new best times."] = "Muestra el tiempo del nivel y celebra nuevos récords.",
    ["Use a smaller vertical popup with less empty space."] = "Usa una ventana vertical más compacta.",
    ["Show Hunter pet skills and Warlock pet training."] = "Muestra habilidades de mascotas de cazador y brujo.",
    ["No decorative animations, similar to earlier GLU releases."] = "Sin animaciones decorativas, similar a las versiones anteriores de GLU.",
    ["Close the popup by right-clicking it."] = "Cierra la ventana haciendo clic derecho.",
    ["Allow the popup to close while the pointer is over it."] = "Permite cerrar la ventana mientras el puntero está encima.",
    ["Use your class colour for popup accents and text."] = "Usa el color de clase para el texto y los adornos.",
    ["Choose the controller button symbols shown in hints."] = "Elige los símbolos de los botones del mando.",
    ["Show weapon training available to your character."] = "Muestra el entrenamiento de armas disponible.",
    ["Show the money required to learn abilities."] = "Muestra el coste de aprender habilidades.",
    ["Abbreviate large stat totals without changing gain counters."] = "Abrevia los totales grandes sin cambiar los incrementos.",
    ["Show only stats relevant to your current class and specialization."] = "Muestra solo las estadísticas relevantes para tu clase y especialización.",
} end)

-- Independent typography and combined level-up summaries.
RegisterLocaleBuilder("esES", function() return {
    ["Stat text size"] = "Tamaño del texto de estadísticas",
    ["Heading text size"] = "Tamaño de los encabezados",
    ["Time to Level text size"] = "Tamaño del texto de tiempo de nivel",
    ["Level %d - %d"] = "Niveles %d - %d",
    ["Time for %d levels: %s"] = "Tiempo para %d niveles: %s",
} end)

-- Optional secondary-stat page. Values come from the selected client flavour.
RegisterLocaleBuilder("esES", function() return {
    ["Show secondary stats"] = "Mostrar estadísticas secundarias",
    ["Secondary Stats"] = "Estadísticas secundarias",
    ["Replace primary stats with secondary stats halfway through the popup."] = "Sustituye las estadísticas principales por las secundarias a la mitad de la duración de la ventana.",
    ["Crit. Strike"] = "Golpe crítico",
    ["Haste"] = "Celeridad",
    ["Mastery"] = "Maestría",
    ["Versatility"] = "Versatilidad",
    ["Hit Chance"] = "Probabilidad de golpe",
    ["Expertise"] = "Pericia",
    ["Attack Power"] = "Poder de ataque",
    ["Ranged Attack Power"] = "Poder de ataque a distancia",
    ["Spell Power"] = "Poder con hechizos",
    ["Healing Power"] = "Poder de sanación",
    ["Armor"] = "Armadura",
    ["Defense"] = "Defensa",
    ["Dodge"] = "Esquivar",
    ["Parry"] = "Parar",
    ["Block"] = "Bloquear",
    ["Armor Penetration"] = "Penetración de armadura",
    ["Mana per 5 sec"] = "Maná cada 5 s",
} end)

-- Shared descriptions for controller and standard Options.
RegisterLocaleBuilder("esES", function() return {
    ["Choose the artwork around the portrait."] = "Elige el diseño que rodea el retrato.",
    ["Choose artwork for textured themes."] = "Elige el diseño para los temas con texturas.",
    ["Stretch or tile the background artwork."] = "Estira o repite la textura del fondo.",
    ["Adjust how dark the background appears."] = "Ajusta la oscuridad del fondo.",
    ["Seconds the popup stays visible after its entrance."] = "Segundos que permanece visible tras la animación de entrada.",
    ["Resize the whole popup in the current layout."] = "Cambia el tamaño de toda la ventana en la disposición actual.",
    ["Resize this text while keeping long lines inside the frame."] = "Cambia el tamaño del texto manteniendo las líneas largas dentro del marco.",
    ["Prevent dragging the popup to a new position."] = "Impide arrastrar la ventana a otra posición.",
    ["Show a test popup without changing level history."] = "Muestra una prueba sin cambiar el historial de niveles.",
    ["Restore default appearance settings."] = "Restaura los ajustes de apariencia predeterminados.",
    ["Enable or disable the GLU level-up popup."] = "Activa o desactiva la ventana de subida de nivel de GLU.",
    ["Hide Blizzard's visual level-up notification."] = "Oculta el aviso visual de subida de nivel de Blizzard.",
    ["Delay the popup until combat ends."] = "Retrasa la ventana hasta que termine el combate.",
    ["Show the GLU shortcut on the minimap."] = "Muestra el acceso de GLU en el minimapa.",
    ["Let clicks pass through the popup to the game."] = "Permite que los clics atraviesen la ventana hacia el juego.",
    ["Choose how high this window sits above other interface elements."] = "Elige la prioridad de esta ventana sobre otros elementos de la interfaz.",
    ["Align stat labels, totals, arrows and gains in shared columns."] = "Alinea nombres, totales, flechas y ganancias en columnas compartidas.",
    ["Use short stat labels, including secondary stats."] = "Usa nombres cortos, también para las estadísticas secundarias.",
    ["Take a screenshot when a real level-up matches the selected milestone interval."] = "Haz una captura de pantalla cuando una subida de nivel real coincida con el intervalo de hitos seleccionado.",
    ["Save available training information when visiting trainers."] = "Guarda la formación disponible al visitar instructores.",
    ["Include profession training in trainer scans."] = "Incluye la formación de profesiones en los escaneos.",
    ["Show unlocks from the gained level instead of earlier levels."] = "Muestra las facultades del nivel alcanzado en lugar de niveles anteriores.",
    ["Hide rank upgrades and show only new abilities."] = "Oculta mejoras de rango y muestra solo facultades nuevas.",
    ["Include training abilities for your character's pet."] = "Incluye las facultades de entrenamiento de tu mascota.",
    ["Show grimoires for your currently summoned pet."] = "Muestra los grimorios de la mascota invocada actualmente.",
    ["Scroll long ability lists sideways instead of adding more rows."] = "Desplaza las listas largas lateralmente en lugar de añadir filas.",
    ["Play the selected replacement sound on level-up."] = "Reproduce el sonido de sustitución seleccionado al subir de nivel.",
    ["Silence Blizzard's ding when using a replacement sound."] = "Silencia el sonido de Blizzard al utilizar uno de sustitución.",
    ["Choose a level-up sound; Default keeps Blizzard audio unchanged."] = "Elige un sonido; Predeterminado conserva el sonido normal de Blizzard.",
    ["Choose which game audio channel plays GLU sounds."] = "Elige el canal de audio del juego para GLU.",
    ["Adjust GLU sound volume where the client supports it."] = "Ajusta el volumen de GLU si el cliente lo permite.",
    ["Preview the selected sound."] = "Escucha el sonido seleccionado.",
    ["Add celebration effects when crossing a ten-level milestone."] = "Añade efectos de celebración al cruzar un hito de diez niveles.",
    ["Add celebration effects when reaching the level cap."] = "Añade efectos al alcanzar el nivel máximo.",
    ["Play the portrait pulse and starburst during the entrance."] = "Anima el pulso y el destello del retrato durante la entrada.",
    ["Make newly learned ability icons shine."] = "Haz brillar los iconos de las facultades recién aprendidas.",
    ["Animate stat totals and highlight their changes."] = "Anima los totales y resalta sus cambios.",
    ["Show decorative particles around the portrait."] = "Muestra partículas decorativas alrededor del retrato.",
    ["Show drifting particles behind the popup content."] = "Muestra partículas flotantes detrás del contenido.",
    ["Animate a glow around textured frame edges."] = "Anima un resplandor en los bordes de los marcos con texturas.",
    ["Let the portrait ring settle into place during the entrance."] = "Deja que el anillo se asiente durante la entrada.",
    ["Animate the section divider lines."] = "Anima las líneas divisorias de las secciones.",
    ["Sweep a bright glint around the portrait ring."] = "Desplaza un reflejo brillante alrededor del anillo.",
    ["Choose the direction stat rows slide in from."] = "Elige la dirección de entrada de las filas de estadísticas.",
    ["Change animation speed without changing display duration."] = "Cambia la velocidad de animación sin cambiar la duración visible.",
    ["Add shadows and glow behind popup text."] = "Añade sombras y brillo detrás del texto.",
    ["Use a separate selected profile for this character."] = "Usa una selección de perfil independiente para este personaje.",
    ["Choose the settings profile to use."] = "Elige el perfil de ajustes que quieres usar.",
    ["Remove scanned trainer data; bundled trainer lists remain."] = "Borra los datos escaneados; conserva las listas incluidas.",
    ["Restore default addon settings."] = "Restaura los ajustes predeterminados del addon.",
    ["Open controls to create, rename or delete profiles."] = "Abre los controles para crear, renombrar o borrar perfiles.",
    ["Reload the interface to apply pending changes."] = "Recarga la interfaz para aplicar los cambios pendientes.",
    ["Share settings by copying a profile code."] = "Comparte ajustes copiando un código de perfil.",
    ["Choose the font used by popup text."] = "Elige la fuente del texto de la ventana.",
    ["Pause a test popup's timeout only while Options is open."] = "Pausa el tiempo de la prueba solo mientras Opciones esté abierto.",
} end)

-- Minimap preview shortcut.
RegisterLocaleBuilder("esES", function() return { ["Middle-click: Preview Level-Up"] = "Clic central: vista previa de subida de nivel" } end)

-- Version 1.5.2 timing and replay controls.
RegisterLocaleBuilder("esES", function() return {
    ["Switch to secondary stats at"] = "Cambiar a estadísticas secundarias al",
    ["Choose the percentage of display time spent on primary stats."] = "Elige el porcentaje del tiempo de visualización dedicado a las estadísticas principales.",
    ["Replace primary stats with secondary stats during the popup."] = "Sustituye las estadísticas principales por las secundarias durante el aviso.",
    ["Right-click: Replay last level-up"] = "Clic derecho: repetir la última subida de nivel",
    ["No recorded level-up to replay yet."] = "Todavía no hay una subida de nivel registrada para repetir.",
} end)

-- Complete main-menu help and expanded animation descriptions.
RegisterLocaleBuilder("esES", function() return {
    ["Adjust the space between popup sections."] = "Ajusta el espacio entre las secciones del aviso.",
    ["Compare trainer services with the bundled catalogue and offer a report when they differ."] = "Compara los servicios del instructor con el catálogo incluido y ofrece un informe si hay diferencias.",
    ["Open saved trainer differences and instructions for exporting a report."] = "Abre las diferencias guardadas y las instrucciones para exportar un informe.",
    ["Include available Warlock grimoires for every demon instead of only the active pet."] = "Incluye los grimorios disponibles para todos los demonios del brujo, no solo la mascota activa.",
    ["Enter an audio path, kit:888 for a SoundKit ID, or file:569593 (or just 569593) for a FileDataID. For your own OGG or MP3, store it in Interface, such as Interface\\MySounds\\ding.ogg, and restart WoW. Theme addons and addons using LibSharedMedia can also provide sounds."] = "Introduce una ruta de audio, kit:888 para un ID de SoundKit o file:569593 (o solo 569593) para un FileDataID. Guarda tus archivos OGG o MP3 en Interface, como Interface\\MySounds\\ding.ogg, y reinicia WoW. Los addons de temas y los que usan LibSharedMedia también pueden proporcionar sonidos.",
    ["Show advanced tuning controls, test commands and performance counters."] = "Muestra ajustes avanzados, comandos de prueba y contadores de rendimiento.",
    ["Print measured addon timings in chat. Debug mode must be enabled to collect them."] = "Imprime los tiempos medidos en el chat. Activa la depuración para recopilarlos.",
    ["Clear performance counters before measuring another popup."] = "Borra los contadores antes de medir otro aviso.",
    ["Choose automatic client detection or force Retail or Forever rules."] = "Elige la detección automática del cliente o fuerza las reglas de Retail o Forever.",
    ["Update the displayed trainer-cache information."] = "Actualiza la información mostrada sobre la caché de instructores.",
    ["Enter a name to create a profile or rename the current one."] = "Introduce un nombre para crear un perfil o renombrar el actual.",
    ["Save the current options as a new profile with the entered name."] = "Guarda los ajustes actuales en un perfil nuevo con el nombre introducido.",
    ["Rename the selected profile. The Default profile cannot be renamed."] = "Renombra el perfil seleccionado. El perfil predeterminado no se puede renombrar.",
    ["Delete the selected profile after confirmation. The Default profile cannot be deleted."] = "Elimina el perfil seleccionado tras confirmar. El perfil predeterminado no se puede eliminar.",
    ["Restore all options to their defaults; recorded level times and trainer reports remain."] = "Restaura los ajustes predeterminados; conserva los tiempos de nivel y los informes guardados.",
    ["Move the 3D portrait closer to or farther from the camera."] = "Acerca o aleja el retrato 3D de la cámara.",
    ["Move the 3D portrait left or right inside its viewport."] = "Mueve el retrato 3D a izquierda o derecha dentro de su área.",
    ["Move the 3D portrait up or down inside its viewport."] = "Mueve el retrato 3D arriba o abajo dentro de su área.",
    ["Turn the 3D portrait around its vertical axis."] = "Gira el retrato 3D sobre su eje vertical.",
    ["Change the size of the 3D character model."] = "Cambia el tamaño del modelo 3D del personaje.",
    ["Change the circular mask that clips the 3D portrait."] = "Cambia la máscara circular que recorta el retrato 3D.",
    ["Change the 3D rendering area around the portrait."] = "Cambia el área de renderizado 3D alrededor del retrato.",
    ["Resize the ring artwork without resizing the portrait."] = "Cambia el tamaño del aro sin cambiar el del retrato.",
    ["Move the ring artwork left or right."] = "Mueve el aro a izquierda o derecha.",
    ["Move the ring artwork up or down."] = "Mueve el aro arriba o abajo.",
    ["Adjust the empty inset between textured borders and popup content."] = "Ajusta el margen vacío entre los bordes con textura y el contenido del aviso.",
    ["Mirror this frame piece horizontally."] = "Refleja horizontalmente esta pieza del marco.",
    ["Mirror this frame piece vertically."] = "Refleja verticalmente esta pieza del marco.",
    ["Change the colour of the named popup element. Class colours may override accent colours."] = "Cambia el color del elemento indicado. Los colores de clase pueden sustituir los colores de acento.",
    ["Tint this individual frame piece."] = "Tiñe solo esta pieza del marco.",
    ["Rotate this individual frame piece."] = "Gira solo esta pieza del marco.",
    ["Set the number of particles for this effect. Zero hides them."] = "Establece cuántas partículas tiene este efecto. Cero las oculta.",
    ["Resize this effect's particles as a percentage of their normal size."] = "Cambia el tamaño de las partículas como porcentaje de su tamaño normal.",
    ["Set how opaque this effect's particles appear. Zero makes them invisible."] = "Establece la opacidad de las partículas. Cero las vuelve invisibles.",
    ["Set the opacity of the named animation. Zero makes it invisible."] = "Establece la opacidad de la animación indicada. Cero la vuelve invisible.",
    ["Play a sound when this animation fires. Enter a WoW sound file ID; 0 silences this cue."] = "Reproduce un sonido al activarse esta animación. Introduce un ID de archivo de sonido de WoW; 0 silencia este efecto.",
    ["Celebrate each ten-level milestone with portrait anticipation, brighter accents and extra stat effects. Classic Mode disables this flair."] = "Celebra cada hito de diez niveles con anticipación del retrato, acentos más brillantes y efectos de estadísticas. El modo clásico desactiva estos adornos.",
    ["At the level cap, add curved class-coloured fireworks, portrait-ring sparks and stronger background motes. Classic Mode disables these effects."] = "Al nivel máximo, añade fuegos artificiales curvos con colores de clase, chispas en el aro y más partículas de fondo. El modo clásico desactiva estos efectos.",
    ["Pulse the portrait ring, then reveal a growing starburst behind the portrait. Milestones and max level also add a repeating portrait shine."] = "Hace pulsar el aro y revela un destello creciente detrás del retrato. Los hitos y el nivel máximo también añaden un brillo periódico al retrato.",
    ["Add a reveal shine, glow and twinkling sparks to newly learned ability icons. Rank upgrades remain unhighlighted."] = "Añade brillo de aparición, resplandor y chispas a las facultades recién aprendidas. Las mejoras de rango no se resaltan.",
    ["Count stat totals up from their old values, then flash the changed numbers. Milestones also add sparks when counting finishes."] = "Anima los totales desde sus valores anteriores y después ilumina los números modificados. Los hitos también añaden chispas al terminar el contador.",
    ["Release small drifting lights around the portrait after its starburst. Requires Portrait pulse and starburst."] = "Libera pequeñas luces flotantes alrededor del retrato después del destello. Requiere el pulso y destello del retrato.",
    ["Show rising particles behind the popup. Milestones and max level increase their density; max level also speeds them up."] = "Muestra partículas ascendentes detrás del aviso. Los hitos y el nivel máximo aumentan su densidad; el nivel máximo también las acelera.",
    ["Sweep a fading glow along textured frame edges during the opening. This effect is unavailable with Modern."] = "Desplaza un resplandor que se desvanece por los bordes con textura al abrirse. No está disponible con Moderno.",
    ["Start the portrait slightly enlarged, then ease it back to normal size. Milestones also add a brief anticipation flash."] = "Empieza con el retrato ligeramente ampliado y vuelve suavemente al tamaño normal. Los hitos añaden un breve destello de anticipación.",
    ["Expand the section divider lines as each section enters. Classic Mode keeps the text transitions but disables this decorative reveal."] = "Extiende las líneas divisorias al entrar cada sección. El modo clásico conserva las transiciones de texto, pero desactiva este adorno.",
    ["Sweep a bright spark around the portrait ring, ending in a larger fading flare. Max level enlarges and flickers the finishing spark."] = "Desplaza una chispa brillante por el aro y termina con un destello mayor que se desvanece. Al nivel máximo, el destello final aumenta y parpadea.",
} end)

-- Trellis theme and independent frame selector.
RegisterLocaleBuilder("esES", function() return { ["Trellis"] = "Celosía" } end)

-- Flat background selector.
RegisterLocaleBuilder("esES", function() return { ["Solid Colour"] = "Color sólido" } end)

-- Background colour/alpha picker help.
RegisterLocaleBuilder("esES", function() return { ["Choose the background colour and transparency. Solid Colour uses this colour directly."] = "Elige el color y la transparencia del fondo. Color sólido usa este color directamente." } end)

-- Marine background selector.
RegisterLocaleBuilder("esES", function() return { ["Coral"] = "Coral" } end)

-- Scratched stone background selector.
RegisterLocaleBuilder("esES", function() return { ["Scratched Stone"] = "Piedra rayada" } end)

-- Independent asset hue preferences and selected-theme reset.
RegisterLocaleBuilder("esES", function() return { ["Reset Theme Hues"] = "Restablecer tonos del tema", ["Restore the selected background, frame and portrait ring to their default hues. Other saved hue preferences are kept."] = "Restaura los tonos predeterminados del fondo, marco y aro del retrato seleccionados. Conserva las demás preferencias guardadas." } end)

-- Atlas background and fill mode label.
RegisterLocaleBuilder("esES", function() return { ["Background Fill Mode"] = "Modo de relleno del fondo" } end)

-- Describe the distinct fill behaviours.
RegisterLocaleBuilder("esES", function() return { ["Choose Fill to preserve proportions and crop excess, Stretch to resize to the frame, or Tile to repeat the artwork."] = "Rellenar conserva las proporciones y recorta el exceso, Estirar adapta al marco y Mosaico repite la imagen." } end)

-- Background-only names; faction theme/frame names remain unchanged.
RegisterLocaleBuilder("esES", function() return { ["Alliance Brick"] = "Ladrillos de la Alianza" } end)

-- Debug-only Options memory readout.
RegisterLocaleBuilder("esES", function() return { ["Memory: %s"] = "Memoria: %s", ["Memory: unavailable"] = "Memoria: no disponible" } end)

-- Profiling is independent of debug commands and disabled after reload.
RegisterLocaleBuilder("esES", function() return { ["Performance profiling enabled."] = "Medición de rendimiento activada.", ["Performance profiling disabled."] = "Medición de rendimiento desactivada.", ["Profiling is off. Use /glu perf on to record measurements."] = "La medición está desactivada. Usa /glu perf on para registrar mediciones." } end)

-- Profiling command help retains literal slash commands.
RegisterLocaleBuilder("esES", function() return { ["  /glu perf on|off   - start or stop performance profiling (off after reload)"] = "  /glu perf on|off   - iniciar/detener la medición (desactivada al recargar)", ["  /glu perf          - print recorded performance diagnostics"] = "  /glu perf          - mostrar los diagnósticos de rendimiento registrados" } end)

-- Level history, account comparisons and temporary debug samples.
RegisterLocaleBuilder("esES", function() return { ["Level History"] = "Historial de niveles", ["Compare account-wide bests"] = "Comparar récords de la cuenta", ["Compare new level times with your fastest recorded level across characters in the same game mode."] = "Compara los nuevos tiempos con el nivel más rápido registrado entre tus personajes del mismo modo de juego.", ["Character"] = "Personaje", ["Choose a character whose recorded level times you want to view."] = "Elige el personaje cuyos tiempos quieres consultar.", ["History mode"] = "Modo del historial", ["View Retail or Forever history. Records are kept separate."] = "Consulta el historial de Retail o Forever. Los registros se mantienen separados.", ["Reset this character's times"] = "Reiniciar tiempos de este personaje", ["Clear this character's recorded times and bests in both game modes. Other characters are kept."] = "Borra los tiempos y récords de este personaje en ambos modos. Conserva los demás personajes.", ["Fill sample times (20h)"] = "Tiempos de prueba (20 h)", ["Fill every level with temporary 20-hour times. New records replace the samples; existing history is not overwritten."] = "Rellena cada nivel con tiempos temporales de 20 horas. Los nuevos récords sustituyen las muestras sin sobrescribir el historial existente.", ["Clear sample history"] = "Borrar historial de prueba", ["Remove the temporary sample times and show real records again."] = "Elimina los tiempos temporales y vuelve a mostrar los registros reales.", ["Only characters with recorded level times are listed. Missing levels are shown as a dash."] = "Solo aparecen personajes con tiempos de nivel registrados. Los niveles sin datos muestran un guion.", ["Sample history (not saved)"] = "Historial de prueba (sin guardar)", ["Recorded: %d / %d"] = "Registrados: %d / %d", ["Total: %s"] = "Total: %s", ["Recorded time"] = "Tiempo registrado", ["Personal best"] = "Récord personal", ["Account best"] = "Récord de cuenta", ["Review recorded level times and your best times across characters. Hover a row to see which character set the personal best."] = "Consulta los tiempos registrados y tus mejores tiempos entre personajes. Pasa el ratón por una fila para ver qué personaje logró el récord personal." } end)

-- Configurable milestone intervals.
RegisterLocaleBuilder("esES", function() return { ["Milestone interval"] = "Intervalo de hitos", ["Every 5 levels"] = "Cada 5 niveles", ["Every 10 levels"] = "Cada 10 niveles", ["Every 20 levels"] = "Cada 20 niveles", ["Choose how often milestone animations and screenshots trigger. Max-level animations use their own toggle."] = "Elige la frecuencia de las animaciones y capturas de pantalla de hitos. Las animaciones de nivel máximo tienen su propia opción.", ["Add celebration effects at the selected milestone interval."] = "Añade efectos en el intervalo de hitos seleccionado.", ["Celebrate the selected milestone interval with portrait anticipation, brighter accents and extra stat effects. Classic Mode disables this flair."] = "Celebra los hitos seleccionados con anticipación del retrato, detalles más brillantes y efectos de estadísticas. El modo clásico desactiva estos efectos." } end)

-- Recovery instructions for popup, audio and profile-sharing failures.
RegisterLocaleBuilder("esES", function() return { ["Could not prepare the level-up popup. Try /reload. If it happens again, report this error: %s"] = "No se pudo preparar la ventana de nivel. Prueba /reload. Si vuelve a ocurrir, comunica este error: %s", ["Could not play the selected sound. Choose another sound in Options > Sound. Details: %s"] = "No se pudo reproducir el sonido elegido. Elige otro en Opciones > Sonido. Detalles: %s", ["The level-up popup could not be shown. Try /reload. If it happens again, report the error above."] = "No se pudo mostrar la ventana de nivel. Prueba /reload. Si vuelve a ocurrir, comunica el error anterior.", ["Paste the complete GLU profile export, then try again."] = "Pega la exportación completa del perfil GLU y vuelve a intentarlo.", ["Export the profile again from an up-to-date GLU installation."] = "Exporta de nuevo el perfil desde una instalación actualizada de GLU." } end)
RegisterLocaleBuilder("esES", function() return { ["Ability Cost Size"] = "Tamaño del coste de habilidades", ["Adjust the size of ability prices for the current layout."] = "Ajusta el tamaño del precio de las habilidades en la disposición actual." } end)
RegisterLocaleBuilder("esES", function() return { ["Learning cost: %s"] = "Coste de aprendizaje: %s", ["%d abilities"] = "%d habilidades", ["Show a test popup without changing level history. Right-click to choose the number of abilities."] = "Muestra una ventana de prueba sin cambiar el historial. Haz clic derecho para elegir el número de habilidades." } end)
RegisterLocaleBuilder("esES", function() return { ["Show prices in tooltips"] = "Mostrar precios al pasar el ratón", ["Show full learning costs when hovering over abilities."] = "Muestra el coste completo al pasar el ratón sobre las habilidades." } end)
RegisterLocaleBuilder("esES", function() return { ["Special Thanks"] = "Agradecimientos especiales" } end)
RegisterLocaleBuilder("esES", function() return {
    ["Stat capture failed: Expected stat changes were still missing after retrying."] = "Error al capturar estadísticas: Los cambios esperados seguían sin aparecer tras varios intentos.",
    ["3D Portrait render failed: The player model did not load in time."] = "Error al mostrar el retrato 3D: El modelo del personaje no se cargó a tiempo.",
    ["3D Portrait render failed: Could not assign the player model."] = "Error al mostrar el retrato 3D: No se pudo asignar el modelo del personaje.",
} end)
RegisterLocaleBuilder("esES", function() return { ["Theme sound"] = "Sonido del tema" } end)
RegisterLocaleBuilder("esES", function() return {
    ["Idle motes sound"] = "Sonido de partículas ambientales",
    ["Fireworks sound"] = "Sonido de fuegos artificiales",
    ["Fade-in sound"] = "Sonido de entrada gradual",
    ["Fade-out sound"] = "Sonido de salida gradual",
    ["Enter a WoW sound file ID to override this cue. Enter 0 to clear the override."] = "Introduce un ID de archivo de sonido de WoW para sustituir este sonido. Introduce 0 para quitar la sustitución.",
} end)
RegisterLocaleBuilder("esES", function() return {
    ["Use Theme Sounds"] = "Usar sonidos del tema",
    ["Play the theme's animation sounds without changing your level-up sound."] = "Reproduce los sonidos de animación del tema sin cambiar tu sonido de subida de nivel.",
    ["Class-coloured portrait background"] = "Fondo del retrato con color de clase",
    ["Fill the background behind the 3D player portrait with your class colour."] = "Rellena el fondo del retrato 3D del personaje con el color de tu clase.",
} end)
RegisterLocaleBuilder("esES", function() return { ["Stat glint sound"] = "Sonido del destello de estadísticas" } end)
RegisterLocaleBuilder("esES", function() return { ["Screenshot every level"] = "Captura de pantalla en cada nivel", ["Take a screenshot after every real level-up."] = "Haz una captura de pantalla después de cada subida de nivel real.", ["Could not save the level-up screenshot."] = "No se pudo guardar la captura de pantalla de la subida de nivel." } end)

-- Core stat names and shared option values.
RegisterLocaleBuilder("esES", function() return {
    ["Strength"] = "Fuerza", ["Agility"] = "Agilidad", ["Stamina"] = "Aguante", ["Intellect"] = "Intelecto", ["Spirit"] = "Espíritu",
    ["Level"] = "Nivel",
    ["Health"] = "Salud", ["Mana"] = "Maná", ["Default"] = "Predeterminado", ["%d pt"] = "%d pt",
    ["Rage"] = "Ira", ["Energy"] = "Energía", ["Focus"] = "Enfoque", ["Runic Power"] = "Poder rúnico", ["Power"] = "Recurso",
} end)

-- Debug reports stay available to players with debug mode off.
RegisterLocaleBuilder("esES", function() return {
    ["%s error has occurred, please type /glu debugreport and send the information to me!"] = "Se ha producido un error (%s). Escribe /glu debugreport y envíame el informe.",
    ["Debug report"] = "Informe de depuración",
    ["No GnomeLevelUp errors have been recorded."] = "No se han registrado errores de GnomeLevelUp.",
    ["Stat capture"] = "Captura de estadísticas",
    ["3D portrait rendering"] = "Renderizado del retrato 3D",
    ["Level-up popup"] = "Ventana de subida de nivel",
    ["Screenshot"] = "Captura de pantalla",
} end)

-- Complete trainer price reporting and clearing saved reports.
RegisterLocaleBuilder("esES", function() return {
    ["Complete trainer reporting"] = "Informes completos de instructores",
    ["Record every readable class trainer price while debug mode is enabled. Export the offered prices with /glu trainerreport."] = "Registra todos los precios legibles de los instructores de clase en modo de depuración. Exporta los precios ofrecidos con /glu trainerreport.",
    ["Clear all"] = "Borrar todo",
    ["Weather motes"] = "Partículas meteorológicas",
    ["Match the current weather behind the popup. Replaces Background motes and adds low haze in heavy rain, snow or sandstorms."] = "Reproduce el tiempo actual detrás de la ventana. Sustituye las partículas de fondo y añade neblina baja con lluvia intensa, nieve intensa o tormentas de arena.",
    ["Show level timeline"] = "Mostrar cronología de niveles",
    ["Timeline skills per level"] = "Habilidades por nivel",
    ["Pin level-up popup"] = "Fijar aviso de subida de nivel",
    ["Unpin level-up popup"] = "Desfijar aviso de subida de nivel",
    ["Preview paused by Options."] = "Vista previa pausada por las opciones.",
    ["Look ahead for timeline abilities"] = "Anticipar técnicas en la cronología",
    ["Timeline Steps"] = "Niveles en la cronología",
    ["Timeline opacity"] = "Opacidad de la cronología",
    ["Timeline colour"] = "Color de la cronología",
    ["Use class colour for timeline"] = "Usar el color de clase en la cronología",
    ["Show progress between levels and upcoming abilities below the popup."] = "Muestra el progreso entre niveles y las próximas habilidades debajo de la ventana.",
    ["Set how many ability icons to show at each timeline marker."] = "Ajusta el número de iconos de habilidad en cada marcador.",
    ["If the last timeline level has no abilities, show the next level with unlocks beneath it."] = "Si el último nivel de la cronología no tiene técnicas, muestra debajo el siguiente nivel que desbloquee alguna.",
    ["Choose how many levels are visible on the timeline."] = "Elige cuántos niveles se muestran en la cronología.",
    ["Adjust the opacity of the timeline below the popup."] = "Ajusta la opacidad de la cronología debajo de la ventana.",
    ["Choose a custom colour for the timeline."] = "Elige un color personalizado para la cronología.",
    ["Use your class colour for the timeline."] = "Usa el color de tu clase en la cronología.",
} end)

RegisterLocaleBuilder("esES", function() return { ["Reset debug settings"] = "Restablecer ajustes de depuración" } end)

RegisterLocaleBuilder("esES", function() return { ["Force 2D portraits in Druid forms"] = "Forzar retratos 2D en formas de druida", ["Use a 2D portrait while transformed and restore the selected portrait when leaving form."] = "Usa un retrato 2D durante la transformación y restaura el retrato seleccionado al salir de la forma." } end)

RegisterLocaleBuilder("esES", function() return { ["Show saved Beast Training skills"] = "Mostrar habilidades de adiestramiento guardadas", ["Experimental feature; may cause issues. Show unlearned skills from your current pet's saved Beast Training list. Open Beast Training to refresh it; saved availability may be out of date and newly available skills may be missing."] = "Función experimental; puede causar problemas. Muestra habilidades sin aprender de la lista de adiestramiento guardada para tu mascota actual. Abre Adiestramiento de bestias para actualizarla; la disponibilidad puede estar desactualizada y pueden faltar habilidades nuevas." } end)

RegisterLocaleBuilder("esES", function() return { ["Restore Debug tuning, including saved portrait adjustments, particles, sound overrides and texture adjustments. Recorded times and reports are kept. Debug mode stays enabled."] = "Restablece los ajustes de depuración, incluidos retratos guardados, partículas, sonidos y texturas. Conserva tiempos e informes. El modo de depuración permanece activado." } end)

RegisterLocaleBuilder("esES", function() return { ["Saved Beast Training"] = "Adiestramiento de bestias guardado", ["Last refreshed: %s"] = "Última actualización: %s", ["Last refreshed: unknown"] = "Última actualización: desconocida", ["Open Beast Training to refresh this list."] = "Abre Adiestramiento de bestias para actualizar esta lista." } end)

RegisterLocaleBuilder("esES", function() return { ["Total played: %s"] = "Tiempo total jugado: %s" } end)

RegisterLocaleBuilder("esES", function() return {
    ["General"] = "General",
    ["Layout"] = "Distribución",
    ["3D portrait controls"] = "Controles del retrato 3D",
    ["Level timeline"] = "Cronología de niveles",
    ["Effects"] = "Efectos",
    ["Controls"] = "Controles",
    ["Screenshots"] = "Capturas de pantalla",
    ["Costs"] = "Costes",
    ["Filters"] = "Filtros",
    ["Particles"] = "Partículas",
    ["Reports"] = "Informes",
    ["Records"] = "Récords",
    ["Expand or collapse this section."] = "Expandir o contraer esta sección.",
} end)

RegisterLocaleBuilder("esES", function() return {
    ["Separate settings for each Druid form"] = "Ajustes separados para cada forma de druida",
    ["Save separate 3D portrait adjustments for each Druid form on this character. Disable forced 2D portraits to use this option."] = "Guarda ajustes de retrato 3D separados para cada forma de druida de este personaje. Desactiva los retratos 2D forzados para usar esta opción.",
} end)

RegisterLocaleBuilder("esES", function() return { ["%d skills left to train"] = "%d habilidades pendientes de aprender" } end)

RegisterLocaleBuilder("esES", function() return {
    ["Show untrained skill count"] = "Mostrar habilidades pendientes de aprender",
    ["Show remaining class training on the minimap button. Counts above nine display as 9+."] = "Muestra las habilidades de clase pendientes en el botón del minimapa. Las cantidades superiores a nueve aparecen como 9+.",
} end)

RegisterLocaleBuilder("esES", function() return { ["Theme and layout"] = "Tema y distribución" } end)

RegisterLocaleBuilder("esES", function() return {
    ["Click to reveal abilities"] = "Revelar habilidades al hacer clic",
    ["Click to reveal this ability"] = "Haz clic para revelar esta habilidad",
    ["Hide abilities in boxes until clicked, with a bigger reveal for new skills. Keeps the popup open until all boxes are revealed. Unavailable with click-through enabled."] = "Oculta las habilidades en cofres hasta hacer clic, con un efecto mayor para las habilidades nuevas. La ventana permanece abierta hasta revelar todos los cofres. No disponible con los clics a través de la ventana activados.",
} end)

RegisterLocaleBuilder("esES", function() return {
    ["Mouseover to reveal abilities"] = "Revelar habilidades al pasar el ratón",
    ["Hide abilities in boxes and play their reveal when the mouse moves over them. Keeps the popup open until all boxes are revealed. Unavailable with click-through enabled."] = "Oculta las habilidades en cofres y reproduce su revelación al pasar el ratón por encima. La ventana permanece abierta hasta revelar todos los cofres. No disponible con los clics a través de la ventana activados.",
} end)

RegisterLocaleBuilder("esES", function() return {
    ["Reveal new skill sound"] = "Sonido al revelar una nueva habilidad",
    ["Reveal new rank sound"] = "Sonido al revelar un nuevo rango",
} end)

RegisterLocaleBuilder("esES", function() return {
    ["Enter one or more WoW sound file IDs, separated by commas. A random sound plays each time. Enter 0 to clear the override."] = "Introduce uno o más ID de archivos de sonido de WoW separados por comas. Se reproducirá un sonido aleatorio cada vez. Introduce 0 para borrar la sustitución.",
} end)

RegisterLocaleBuilder("esES", function() return {
    ["Use GLU Sounds"] = "Usar sonidos de GLU",
    ["Play GLU's animation sounds without changing your level-up sound."] = "Reproduce los sonidos de animación de GLU sin cambiar el sonido de subida de nivel.",
} end)

RegisterLocaleBuilder("esES", function() return { ["Unrevealed ability"] = "Habilidad sin revelar" } end)

RegisterLocaleBuilder("esES", function() return {
    ["Effect volume"] = "Volumen de efectos",
    ["Reveal volume"] = "Volumen de revelación",
    ["Adjust GLU's built-in effects. Custom files and theme sounds use their own volume."] = "Ajusta el volumen de los efectos integrados de GLU. Los archivos personalizados y los sonidos de los temas usan su propio volumen.",
    ["Adjust GLU's built-in ability reveal sounds. Custom files and theme sounds use their own volume."] = "Ajusta el volumen de los sonidos integrados de revelación de facultades de GLU. Los archivos personalizados y los sonidos de los temas usan su propio volumen.",
} end)

RegisterLocaleBuilder("esES", function() return {
    ["Gentler effects"] = "Efectos suaves",
    ["Screenshot personal bests"] = "Capturar récords personales",
    ["Screenshot guild records"] = "Capturar récords de hermandad",
    ["Soften bright flashes and reduce sparkles while keeping movement and ability reveals. Your individual effect settings are preserved."] = "Suaviza los destellos y reduce las chispas, manteniendo el movimiento y las revelaciones de facultades. Conserva tus ajustes individuales.",
    ["Capture a screenshot when you beat a personal level time or full-run record. Previews and replays are excluded."] = "Toma una captura cuando superas un récord personal de nivel o del recorrido completo. No incluye vistas previas ni repeticiones.",
    ["Capture a screenshot when you set a guild level time or full-run record. Previews and replays are excluded."] = "Toma una captura cuando estableces un récord de hermandad de nivel o del recorrido completo. No incluye vistas previas ni repeticiones.",
} end)

RegisterLocaleBuilder("esES", function() return {
    ["  /glu test [level] - preview a level-up, with milestone or max-level effects when applicable"] = "  /glu test [level] - previsualizar una subida de nivel, con efectos de hito o nivel máximo cuando corresponda",
    ["  /glu test count <1-30> - preview a chosen number of sample abilities"] = "  /glu test count <1-30> - previsualizar una cantidad elegida de facultades de ejemplo",
    ["  /glu test <max level> <personal|guild|both> [level|all] - preview full-run/final-level records (debug mode)"] = "  /glu test <max level> <personal|guild|both> [level|all] - previsualizar récords del recorrido completo y del último nivel (modo de depuración)",
    ["  /glu testlevels <from> <to> [1-30] - preview combined level gains (debug mode)"] = "  /glu testlevels <from> <to> [1-30] - previsualizar varios niveles ganados juntos (modo de depuración)",
    ["  /glu options       - open the settings page (also under Options > AddOns)"] = "  /glu options       - abrir los ajustes (también en Opciones > AddOns)",
    ["  /glu sound         - toggle the level-up sound"] = "  /glu sound         - activar o desactivar el sonido de subida de nivel",
    ["  /glu duration N    - set how long the screen stays up (seconds)"] = "  /glu duration N    - establecer cuánto tiempo aparece la ventana, en segundos",
    ["  /glu mode <x>      - use retail/forever training data, or auto-detect"] = "  /glu mode <x>      - usar datos de instructores de Retail/Forever o la detección automática",
    ["  /glu scan          - toggle auto-saving trainer data when you visit a trainer"] = "  /glu scan          - activar o desactivar el guardado automático de datos al visitar instructores",
    ["  /glu scanprof      - toggle including profession trainers in that scan"] = "  /glu scanprof      - incluir o excluir instructores de profesión de ese registro",
    ["  /glu trainerreport - export observed trainer catalogue changes"] = "  /glu trainerreport - exportar los cambios observados en el catálogo de instructores",
    ["  /glu trainerreport clear - clear saved change reports"] = "  /glu trainerreport clear - borrar los informes de cambios guardados",
    ["  /glu cleartraining - wipe all scanned trainer data (fixes old bad/duplicate entries)"] = "  /glu cleartraining - borrar los datos de instructores registrados, incluidas entradas incorrectas o duplicadas",
    ["  /glu debug [on|off] - enable or disable debug commands (off by default)"] = "  /glu debug [on|off] - activar o desactivar comandos de depuración (desactivados por defecto)",
    ["  /glu dumptraining - print cached skills and learned status"] = "  /glu dumptraining - mostrar facultades en caché y si están aprendidas",
    ["  /glu dumpskills    - print Skills-tab, equipped, and trainable weapon data"] = "  /glu dumpskills    - mostrar datos de la pestaña Habilidades, armas equipadas y armas que se pueden aprender",
    ["  /glu testtrainer   - print the current unlearned skill list"] = "  /glu testtrainer   - mostrar la lista actual de facultades sin aprender",
    ["  /glu debugtime <new|slower|best|guild> - preview personal or guild time records (debug mode)"] = "  /glu debugtime <new|slower|best|guild> - previsualizar récords de tiempo personales o de hermandad (modo de depuración)",
    ["  /glu debugportrait <info|delay|fail|unmasked|cat|bear|moonkin|travel|aquatic|tree> [nightelf|skyborne|tauren] - test 3D portraits and Druid forms (debug mode)"] = "  /glu debugportrait <info|delay|fail|unmasked|cat|bear|moonkin|travel|aquatic|tree> [nightelf|skyborne|tauren] - probar retratos 3D y formas de druida (modo de depuración)",
    ["  /glu debugstats <old> <new> | reset - exact Strength totals, randomized remaining stats (debug mode)"] = "  /glu debugstats <old> <new> | reset - totales exactos de Fuerza y otras estadísticas aleatorias (modo de depuración)",
    ["  /glu debugmilestone <1-1000> | reset - save a custom milestone interval (active in debug mode)"] = "  /glu debugmilestone <1-1000> | reset - guardar un intervalo de hitos personalizado, activo en modo de depuración",
    ["  /glu debugweather <0-4> <0-1> - preview rain (1), snow (2), sandstorm (3), or no effect (0 and 4) in debug mode"] = "  /glu debugweather <0-4> <0-1> - previsualizar lluvia (1), nieve (2), tormenta de arena (3) o ningún efecto (0 y 4) en modo de depuración",
    ["  /glu resettimers - clear this character's recorded level timers and best times"] = "  /glu resettimers - borrar los tiempos por nivel y récords personales de este personaje",
    ["  /glu memory        - print current addon memory usage"] = "  /glu memory        - mostrar la memoria que usa actualmente el addon",
    ["  /glu debugreport   - open a copyable report of recent addon errors"] = "  /glu debugreport   - abrir un informe copiable de errores recientes del addon",
    ["  /glu perf reset    - clear performance counters"] = "  /glu perf reset    - reiniciar los contadores de rendimiento",
    ["  /glu combat        - toggle waiting for combat to end before showing"] = "  /glu combat        - activar o desactivar la espera hasta que termine el combate antes de mostrar la ventana",
    ["Duration set to %ds."] = "Duración establecida en %ds.",
    ["Current duration is %ds. Use /glu duration <seconds>."] = "Duración actual: %ds. Usa /glu duration <seconds>.",
    ["Mode set to %s (currently resolves to \"%s\")."] = "Modo establecido en %s (detectado actualmente: \"%s\").",
    ["Current mode is \"%s\" (resolves to \"%s\"). Use /glu mode <retail|forever|auto>."] = "Modo actual: \"%s\" (detectado: \"%s\"). Usa /glu mode <retail|forever|auto>.",
    ["Cleared all scanned trainer data. Visit a trainer again to re-scan it."] = "Datos de instructores registrados borrados. Visita un instructor para registrarlos de nuevo.",
    ["Commands:"] = "Comandos:",
} end)

RegisterLocaleBuilder("esES", function() return {
} end)

RegisterLocaleBuilder("esES", function() return {
    ["Adjust GLU's built-in effects. The slider previews a GLU sound. Custom files and theme sounds use their own volume."] = "Ajusta el volumen de los efectos integrados de GLU. Los archivos personalizados y los sonidos de los temas usan su propio volumen. El deslizador reproduce un sonido de GLU como vista previa.",
    ["Adjust GLU's built-in ability reveal sounds. The slider previews a GLU sound. Custom files and theme sounds use their own volume."] = "Ajusta el volumen de los sonidos integrados de revelación de facultades de GLU. Los archivos personalizados y los sonidos de los temas usan su propio volumen. El deslizador reproduce un sonido de GLU como vista previa.",
} end)

RegisterLocaleBuilder("esES", function() return {
    ["Enable \"%s\" to use this option."] = "Activa «%s» para usar esta opción.",
    ["Disable \"%s\" to use this option."] = "Desactiva «%s» para usar esta opción.",
    ["This option is only available to Hunters."] = "Esta opción solo está disponible para cazadores.",
    ["This option is only available to Warlocks."] = "Esta opción solo está disponible para brujos.",
    ["This option is only available to Druids."] = "Esta opción solo está disponible para druidas.",
    ["Trainer options are only available in WoW: Forever."] = "Las opciones de instructores solo están disponibles en WoW: Forever.",
    ["Select a textured theme to use this option."] = "Selecciona un tema con texturas para usar esta opción.",
    ["Select a custom theme pack to use its sounds."] = "Selecciona un paquete de tema personalizado para usar sus sonidos.",
    ["Select a portrait ring to change its hue."] = "Selecciona un marco de retrato para cambiar su tono.",
    ["Select \"No portrait ring\" to change the portrait border colour."] = "Selecciona «Sin marco de retrato» para cambiar el color del borde del retrato.",
    ["This client does not provide weather information."] = "Este cliente no proporciona información meteorológica.",
    ["Bundled trainer data is already available. Enable debug mode to capture trainer data."] = "Ya se incluyen datos de instructores. Activa el modo de depuración para recopilar datos de instructores.",
    ["Choose a replacement level-up sound to use this option."] = "Elige un sonido de subida de nivel alternativo para usar esta opción.",
    ["This client does not support separate sound volume controls."] = "Este cliente no permite controlar el volumen de los sonidos por separado.",
    ["The selected sound uses game or theme volume and cannot be adjusted here."] = "El sonido seleccionado usa el volumen del juego o del tema y no puede ajustarse aquí.",
    ["Select a profile other than Default to rename or delete it."] = "Selecciona un perfil distinto al predeterminado para renombrarlo o eliminarlo.",
    ["Select a character with recorded level times first."] = "Primero selecciona un personaje con tiempos de nivel registrados.",
    ["Select Player 3D portrait to use this option."] = "Selecciona el retrato 3D del jugador para usar esta opción.",
} end)

RegisterLocaleBuilder("esES", function() return {
    ["Enabling this turns off \"%s\"."] = "Activar esta opción desactiva «%s».",
    ["Enabling this turns off \"%s\" and \"%s\"."] = "Activar esta opción desactiva «%s» y «%s».",
} end)

RegisterLocaleBuilder("esES", function() return {
    ["Ability filter"] = "Filtro de habilidades",
    ["No filter"] = "Sin filtro",
    ["This level only"] = "Solo este nivel",
    ["Latest rank only"] = "Solo el último rango",
    ["Choose one filter for the abilities shown in the popup."] = "Elige un filtro para las habilidades que se muestran en la ventana.",
    ["Show all available abilities without a level or rank filter."] = "Mostrar todas las habilidades disponibles sin filtrar por nivel o rango.",
    ["Temporarily disabled by \"%s\". Your saved setting returns when it is turned off."] = "Desactivado temporalmente por «%s». Tu ajuste se restaurará cuando desactives esa opción.",
    ["Using a 2D portrait while in Druid form. Your 3D portrait selection and adjustments are kept."] = "Se usa un retrato 2D en forma de druida. Se conservan tu selección de retrato 3D y sus ajustes.",
    ["%s (temporarily overridden)"] = "%s (anulado temporalmente)",
} end)

RegisterLocaleBuilder("esES", function() return {
    ["Adjust supported GLU and theme effects. Previews use the active sound source; audio files use game volume."] = "Ajusta los efectos compatibles de GLU y del tema. La vista previa usa la fuente de sonido activa; los archivos de audio usan el volumen del juego.",
    ["Adjust supported GLU and theme ability reveal sounds. Previews use the active sound source; audio files use game volume."] = "Ajusta los sonidos compatibles de revelación de habilidades de GLU y del tema. La vista previa usa la fuente de sonido activa; los archivos de audio usan el volumen del juego.",
    ["The selected sounds are audio files and use the game's volume settings."] = "Los sonidos seleccionados son archivos de audio y usan los ajustes de volumen del juego.",
    ["Enable \"Use GLU Sounds\" or \"Use Theme Sounds\" to use this option."] = "Activa «Usar sonidos de GLU» o «Usar sonidos del tema» para usar esta opción.",
    ["No sounds are enabled for this group."] = "No hay sonidos activados para este grupo.",
    ["Only some selected sounds support volume adjustment. Audio files keep using game volume."] = "Solo algunos sonidos seleccionados permiten ajustar su volumen. Los archivos de audio siguen usando el volumen del juego.",
} end)

RegisterLocaleBuilder("esES", function() return {
    ["Right-click to reveal all remaining abilities."] = "Haz clic derecho para revelar todas las habilidades restantes.",
    ["%s: Reveal this ability"] = "%s: Revelar esta habilidad",
    ["%s: Reveal all abilities"] = "%s: Revelar todas las habilidades",
} end)

RegisterLocaleBuilder("esES", function() return {
    ["Sound name"] = "Nombre del sonido",
    ["Add"] = "Añadir",
    ["Enter a name for this sound, then press +."] = "Introduce un nombre para este sonido y pulsa +.",
    ["Save this sound in the Sound dropdown for all characters. Reuse a name to update its sound."] = "Guarda este sonido en la lista Sonido para todos los personajes. Reutiliza un nombre para actualizar su sonido.",
    ["Enter a sound name and a valid audio path, SoundKit ID or FileDataID first."] = "Introduce primero un nombre y una ruta de audio, un ID de SoundKit o un FileDataID válido.",
} end)

RegisterLocaleBuilder("esES", function() return {
    ["Remove saved sound"] = "Eliminar sonido guardado",
    ["Remove the selected user-added sound from the dropdown. The audio file is kept."] = "Elimina de la lista el sonido añadido por el usuario que está seleccionado. El archivo de audio se conserva.",
    ["Select a user-added sound to remove it from the list."] = "Selecciona un sonido añadido por el usuario para eliminarlo de la lista.",
    ["You %s restart World of Warcraft once your sounds have been registered."] = "%s reiniciar World of Warcraft una vez registrados tus sonidos.",
} end)

RegisterLocaleBuilder("esES", function() return {
    ["You can also use %s or %s, for example %s or %s, this does not require a restart."] = "También puedes usar %s o %s, por ejemplo %s o %s. Esto no requiere reiniciar el juego.",
    ["must"] = "Debes",
} end)
