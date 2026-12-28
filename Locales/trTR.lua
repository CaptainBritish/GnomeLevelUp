local _, ns = ...
local RegisterLocaleBuilder = ns.RegisterLocaleBuilder

-- trTR: Türkçe. English UI strings are the keys; keep format arguments unchanged.
-- Lines whose text is still in English have not been translated yet.

RegisterLocaleBuilder("trTR", function() return {
    ["Reset tab"] = "Sekmeyi sıfırla",
    ["Reset All"] = "Tümünü sıfırla",
    ["Reset %s"] = "%s ayarlarını sıfırla",
    ["This tab has no settings to reset."] = "Bu sekmede sıfırlanacak ayar yok.",
    ["Search"] = "Ara",
    ["Reset this tab"] = "Bu sekmeyi sıfırla",
    ["No matching options."] = "Eşleşen seçenek bulunamadı.",
    ["Clear the search to reset a tab."] = "Sekmeyi sıfırlamak için aramayı temizle.",
    ["Restore this tab's defaults. Saved sounds, profiles, trainer data and recorded times are kept."] = "Bu sekmenin varsayılan ayarlarını geri yükler. Kaydedilen sesler, profiller, eğitmen verileri ve süreler korunur.",
    ["New Guild Record!"] = "Yeni Lonca Rekoru!",
    ["Delete"] = "Sil",
    ["Unknown"] = "Bilinmiyor",
    ["Local"] = "Yerel",
    ["Direct"] = "Doğrudan",
    ["Relayed"] = "Aktarılan",
    ["Received from: %s"] = "Gönderen: %s",
    ["Received at: %s"] = "Alınma zamanı: %s",
    ["Record source: %s"] = "Rekor kaynağı: %s",
    ["Warning: You are about to remove this record for everyone online right now. This is not reversable."] = "Uyarı: Bu rekoru şu anda çevrimiçi olan tüm kullanıcılar için silmek üzeresiniz. Bu işlem geri alınamaz.",
    ["Delete this record for all online users."] = "Bu rekoru tüm çevrimiçi kullanıcılar için sil.",

    ["Share level times with guild"] = "Seviye sürelerini loncayla paylaş",
    ["Share completed level times with guild members using GLU and show guild records in Level History."] = "Tamamlanan seviyelerin sürelerini GLU kullanan lonca üyeleriyle paylaşır ve Seviye Geçmişinde lonca rekorlarını gösterir.",
    ["Guild record"] = "Lonca rekoru",

    ["%s (recommended for gamepad)"] = "%s (Kontrolcü için önerilen)",
    ["%s hue"] = "Ton: %s",
    ["%s rotation"] = "Açı: %s",
    ["A to clear"] = "A: Temizle",
    ["A to play"] = "A: Oyna",
    ["A to preview"] = "A: Önizle",
    ["A to print"] = "A: Yazdır",
    ["A to reset"] = "A: Sıfırla",
    ["A trainer rescan is required."] = "Eğitmen listesi yeniden taranmalı.",
    ["Abilities"] = "Beceriler",
    ["Abilities header"] = "Beceriler başlığı",
    ["Ability icon border"] = "Beceriler ikon kenarları",
    ["Adjust"] = "Ayarla",
    ["Alarm Clock"] = "Alarm",
    ["Alliance"] = "Alliance",
    ["Alliance ring"] = "Alliance çemberi",
    ["Allow click-through"] = "Tıklamaları görmezden gel",
    ["Alternate"] = "Alternatif",
    ["Ambience"] = "Ambiyans",
    ["Animation"] = "Animasyon",
    ["Animation speed"] = "Animasyon hızı",
    ["Appearance"] = "Görünüş",
    ["Auction Window Open"] = "Açık Artırma Penceresi Açık",
    ["Auto (below preview)"] = "Otomatik (Önizleme altı)",
    ["Auto Detect"] = "Otomatik Ayar",
    ["Automatically save trainer data"] = "Eğitmen listesini otomatik olarak kaydet",
    ["Background"] = "Arkaplan",
    ["Background hue"] = "Arkaplan tonu",
    ["Background opacity"] = "Arkaplan opaklığı",
    ["Background texture"] = "Arkaplan deseni",
    ["Black Metal"] = "Siyah Metal",
    ["Bloodlord Mandokir"] = "Kanlordu Mandokir",
    ["Bottom edge"] = "Alt kenar",
    ["Bottom-left corner"] = "Sol-alt köşe",
    ["Bottom-right corner"] = "Sağ-alt köşe",
    ["by %s"] = "%s tarafından",
    ["Cache Status"] = "Önbellek durumu",
    ["Cache status unavailable."] = "Önbellek durumu müsait değil.",
    ["Center"] = "Orta",
    ["Changes apply after reloading the UI."] = "Değişiklikler arayüzü yeniden yüklendikten sonra uygulanır.",
    ["Class icon"] = "Sınıf ikonu",
    ["Clear trainer cache"] = "Eğitmen önbelleğini temizle",
    ["Click to open options"] = "Ayarları açmak için tıkla",
    ["Close"] = "Kapat",
    ["Colors"] = "Renkler",
    ["Compact Layout"] = "Sıkı düzen",
    ["Controller glyphs"] = "Kontrolcü ikonları",
    ["Controller menu frame strata"] = "Kontrolcü menüsü çerçeve katmanı",
    ["Copper ring"] = "Bakır çember",
    ["Custom"] = "Kişisel",
    ["Custom sound"] = "Kişisel ses",
    ["Custom sound file"] = "Kişisel ses dosyası",
    ["Debug"] = "Hata ayıklama",
    ["Default font"] = "Varsayılan font",
    ["Dialog"] = "Diyalog",
    ["Display duration"] = "Gösterim süresi",
    ["Don't show until combat ends"] = "Mücadele bitene kadar gösterme",
    ["Drag to move"] = "Beceri ettirmek için sürükle",
    ["Enable addon"] = "Addon'u etkinleştir",
    ["Enable debug commands"] = "Hata ayıklama komutlarını etkinleştir",
    ["Equal-width stat text"] = "Karakter istatistikleri yazısı tek boy",
    ["Fill"] = "Doldur",
    ["Filter grimoires by active pet"] = "Büyü kitaplarını aktif şeytanına göre filtrele",
    ["Flavor: %s\nClass: %s\nCached abilities: %d\nLast trainer: %s\nLast scan: %s\nSchema: %d%s"] = "Oyun: %s\nSınıf: %s\nÖnbellekteki beceriler: %d\nSon eğitmen: %s\nSon tarama: %s\nŞema: %d%s",
    ["Flip H"] = "Yatay aynala",
    ["Flip V"] = "Dikey aynala",
    ["Font"] = "Font",
    ["Frame"] = "Çerçeve",
    ["Frame hue"] = "Çerçeve tonu",
    ["Frame strata"] = "Çerçeve katmanı",
    ["Fullscreen"] = "Tam Ekran",
    ["Fullscreen Dialog"] = "Tam Ekran Diyalog",
    ["GnomeLevelUp - Controller options"] = "GnomeLevelUp - Kontrolcü ayarları",
    ["Gnomeregan"] = "Gnomeregan",
    ["Hide Blizzard level-up toast"] = "Blizzard seviye atlama bildirimini gizle",
    ["High"] = "Yüksek",
    ["Horde"] = "Horde",
    ["Horde ring"] = "Horde çemberi",
    ["Ignore mouseover delay"] = "Fareyle üzerine gelme gecikmesini görmezden gel",
    ["Improved value"] = "İyileşmiş değer",
    ["Include profession trainers"] = "Meslek eğitmenlerini de ekle",
    ["Language"] = "Dil",
    ["Left"] = "Sol",
    ["Left edge"] = "Sol kenar",
    ["Level %d"] = "%d. Seviye",
    ["Level Up (default)"] = "Seviye Atlama (varsayılan)",
    ["Level number"] = "Seviye numarası",
    ["Lock Location"] = "Konumu kilitle",
    ["Low"] = "Düşük",
    ["Master"] = "Genel ses seviyesi",
    ["Medium"] = "Orta",
    ["Mode"] = "Mod",
    ["Modern"] = "Modern",
    ["Move"] = "Beceri ettir",
    ["Music"] = "Müzik",
    ["Mute Blizzard level-up sound"] = "Blizzard seviye atlama bildiriminin sesini kapat",
    ["Never"] = "Asla",
    ["New trainer entries saved: %d (%s)."] = "Kaydedilen yeni beceriler: %d (Eğitmen: %s).",
    ["No new skills this level"] = "Bu seviyede yeni beceri yok.",
    ["No portrait ring"] = "Portre çemberi yok",
    ["No stat changes"] = "Karakter istatistiklerin değişiklik yok.",
    ["No trainer data for this class.\nVisit your class trainer."] = "Bu sınıf için eğitmen verisi yok.\nSınıf eğitmenine uğra.",
    ["No unlearned skills available"] = "Öğrenilmemiş beceri yok",
    ["None"] = "Hiçbiri",
    ["Off"] = "Kapalı",
    ["On"] = "Açık",
    ["Hide rank upgrades"] = "Rütbe yükseltmelerini gizle",
    ["Show new abilities"] = "Yeni yetenekleri göster",
    ["Show abilities, spell ranks, and training unlocks in the level-up popup and timeline."] = "Seviye atlama penceresinde ve zaman çizelgesinde yetenekleri, büyü rütbelerini ve öğrenilebilecek becerileri gösterir.",
    ["Only show the latest spell rank"] = "Yalnızca en yüksek büyü rütbesini göster",
    ["When several ranks of a spell are available, show only the highest unlearned rank."] = "Bir büyünün birden fazla rütbesi öğrenilebiliyorsa, henüz öğrenmediğin en yüksek rütbeyi gösterir.",
    ["Only skills unlocked at this level"] = "Sadece bu seviyede açılan beceriler",
    ["Open Controller Options"] = "Kontrolcü Ayarlarını Aç",
    ["Place your custom sound somewhere in your WoW directory, then input the location below. For example %s, then hit the %s button and restart WoW.\n\nCustom sounds must be in %s or %s format. Do not place it in your Addons folder or it may be deleted by the Curse Client."] = "Kişisel sesini WoW klasörünün içinde bir yere koy, ardından yolunu aşağıya gir. Örneğin %s, sonra %s düğmesine bas ve WoW'u yeniden başlat.\n\nKişisel sesler %s veya %s biçiminde olmalıdır. Addons klasörüne koyma; Curse istemcisi dosyaları silebilir.",
    ["Play sound"] = "Ses oynat",
    ["Play sound on level up"] = "Seviye atlamada ses oynat",
    ["Player portrait"] = "Oyuncu portresi",
    ["Popup scale"] = "Pencere boyutu",
    ["Portrait"] = "Portre",
    ["Portrait border"] = "Portre kenarı",
    ["Portrait ring"] = "Portre çemberi",
    ["Portrait ring hue"] = "Portre çemberi tonu",
    ["Portrait ring offset X"] = "Portre çemberi X dengesi",
    ["Portrait ring offset Y"] = "Portre çemberi Y dengesi",
    ["Portrait ring scale"] = "Portre çemberi boyutu",
    ["Preview Level-Up"] = "Seviye atlama önizle",
    ["Print performance report"] = "Performans raporunu yazdır",
    ["Quest Complete"] = "Görev Tamamlandı",
    ["Ready Check"] = "Hazırlık Kontrolü",
    ["Reduced motion"] = "Düşük hareket",
    ["Refresh Cache Status"] = "Önbellek Durumunu Yenile",
    ["Reload UI"] = "Arayüzü yeniden yükle",
    ["Reset Appearance"] = "Görünümü sıfırla",
    ["Reset all options"] = "Tüm ayarları sıfırla",
    ["Reset performance data"] = "Performans verilerini sıfırla",
    ["Reset to Defaults"] = "Varsayılanlara dön",
    ["Right"] = "Sağ",
    ["Right edge"] = "Sağ kenar",
    ["Right-click to close"] = "Kapatmak için sağ tıkla",
    ["Right-click to toggle the addon"] = "Addon'u açıp kapatmak için sağ tıkla",
    ["Section divider"] = "Bölüm bölücü",
    ["Section padding"] = "Bölüm dolgusu",
    ["Select"] = "Seç",
    ["Show Hunter pet abilities"] = "Hunter evcil hayvanları becerilerini göster",
    ["Show Warlock pet abilities"] = "Warlock şeytanları becerilerini göster",
    ["Show all available grimoires"] = "Tüm büyü kitaplarını göster",
    ["Show learning costs"] = "Beceri öğrenim ücretlerini göster",
    ["Show minimap button"] = "Mini-harita butonunu göster",
    ["Show text shadows"] = "Yazı gölgelerini göster",
    ["Show time played this level"] = "Bu seviyede geçirilen süreyi göster",
    ["Show unlearned weapon skills"] = "Öğrenilmemiş silah becerilerini göster",
    ["Skipped %d future skills without a readable required level."] = "Seviye gereksinimi okunamayan %d adet gelecek beceri atlandı.",
    ["Slide direction"] = "Kayma yönü",
    ["Some options are not available in the controller menu."] = "Bazı seçenekler kontrolcü menüsünde mevcut değildir.",
    ["Sound"] = "Ses",
    ["Sound Effects"] = "Ses efektleri",
    ["Sound channel"] = "Ses kanalı",
    ["Sound volume"] = "Ses seviyesi",
    ["Stat name / old value"] = "İstatistik / eski değer",
    ["Stats Gained"] = "Kazanılan İstatistik",
    ["Stats header"] = "İstatistik başlığı",
    ["Steel ring"] = "Çelik çember",
    ["Stretch"] = "Uzat",
    ["Suspend Preview"] = "Önizlemeyi Durdur",
    ["Tabs"] = "Sekmeler",
    ["Text"] = "Yazı",
    ["Textures"] = "Desenler",
    ["The level-up screen failed to display (see above). Please report this error."] = "Seviye atlama ekranı gösterilemedi (yukarıya bak). Lütfen bu hatayı bildir.",
    ["Theme"] = "Tema",
    ["Tile"] = "Döşeme",
    ["Time to level: %dh %02dm"] = "Seviye atlama süresi: %d sa %02d dk",
    ["Time to level: %dm %02ds"] = "Seviye atlama süresi: %d dk %02d sn",
    ["Time to level: %ds"] = "Seviye atlama süresi: %d sn",
    ["Title"] = "Başlık",
    ["Tooltip (highest)"] = "İpucu (en yüksek)",
    ["Top edge"] = "Üst kenar",
    ["Top-left corner"] = "Sol-üst kenar",
    ["Top-right corner"] = "Sağ-üst kenar",
    ["Trainer Data"] = "Eğitmen Verisi",
    ["Trainer data was updated. Visit your class trainer once to rescan skills and costs."] = "Eğitmen verisi güncellendi. Becerileri ve öğrenim ücretlerini taramak için sınıf eğitmenine uğra.",
    ["Use class colors"] = "Sınıf renklerini kullan",
    ["Use horizontal scrolling"] = "Yatay kaydırma kullan",
    ["Version %s"] = "Versiyon %s",
    ["Grimoires"] = "Büyü Kitapları",
    ["Weapon skills: %s"] = "Silah becerileri: %s",
    ["Wood Panel"] = "Odun panel",
    ["addon %s"] = "addon %s",
    ["error:"] = "hata:",
    ["this trainer"] = "bu eğitmen",
    ["unknown"] = "bilinmeyen",

    -- Register the startup message before selecting the initial language.
    -- Core applies the saved choice at ADDON_LOADED.
    ["Welcome to GnomeLevelUp! As of 1.4.0 you no longer need to scan trainers manually, the list is pre-populated! Please report any issues you encounter to me on GitHub or Curseforge!"] = "GnomeLevelUp'a hoşgeldin! 1.4.0 versiyonundan itibaren eğitmenleri kendin taramana gerek yok, eğitmen listeleri önceden hazırlandı. Lütfen gördüğün bütün problemleri GitHub veya Curseforge üzerinden bana bildir!",

    -- Trainer-change monitoring and report export.
    ["Check trainer lists for catalogue changes"] = "Katalog değişiklikleri için eğitmen listesini kontrol et",
    ["Export trainer report"] = "Eğitmen raporunu çıkart",
    ["No trainer catalogue differences have been recorded."] = "Hiç bir eğitmen katalog değişikliği kaydedilmedi.",
    ["After /reload or logout, send the saved file to the addon author on GitHub or Curseforge. It includes your GnomeLevelUp settings. Alternatively, copy the report-only JSON below."] = "/reload veya karakterden çıktıktan sonra kaydedilen dosyayı Addon yapımcısına GitHub veya Curseforge üzerinden ilet. Dosya senin GnomeLevelUp ayarlarını da içerir. Alternatif olarak aşağıdaki JSON bloğunu kopyala, sadece raporu içerir.",
    ["A change in the trainer data has been detected, please type /glu trainerreport and submit the file to me!"] = "Eğitmen verisinde değişiklik bulundu, lütfen /glu trainerreport yaz ve dosyayı bana ilet!",
    ["Report options: type %s to open the export window and copy report-only JSON."] = "Rapor ayarları: Dışa aktarım penceresini açmak için %s yaz, ve sadece rapor içeren JSON bloğunu kopyala.",
    ["Trainer reports cleared."] = "Eğitmen raporları temizlendi.",
    ["Saved report file after /reload or logout (inside your current WoW client folder): %s"] = "/reload veya karakterden çıktıkdan sonra kaydedilen dosya (WoW klasörü içinde): %s",
    ["Report file: %s"] = "Rapor dosyası: %s",

    -- Level-up visual effects and ability classification.
    ["Portrait pulse and starburst"] = "Portre nabzı ve yıldız patlaması",
    ["Highlight new abilities"] = "Yeni becerileri belirginleştir",
    ["Emphasize stat gains"] = "İstatistik kazanımlarını belirginleştir",
    ["New ability"] = "Yeni beceri",
    ["Current rank"] = "Mevcut rütbe",
    ["Rank upgrade"] = "Yeni rütbe",

    -- Optional texture effects, shared by both Animation menus.
    ["Portrait sparks"] = "Portre kıvılcımları",
    ["Background embers"] = "Arkaplan korları",
    ["Frame edge glow"] = "Çerçeve kenar parıltısı",

    -- Debug-only particle tuning. Counts, size and peak opacity are independent.
    ["Portrait mote count"] = "Portre zerre sayısı",
    ["Portrait mote size (%)"] = "Portre zerre boyutu (%)",
    ["Portrait mote opacity (%)"] = "Portrait zerre opaklığı (%)",
    ["Starburst mote count"] = "Yıldız patlaması zerre sayısı",
    ["Starburst mote size (%)"] = "Yıldız patlaması zerre boyutu (%)",
    ["Starburst mote opacity (%)"] = "Yıldız patlaması zerre opaklığı (%)",
    ["Background ember count"] = "Arkaplan kor sayısı",
    ["Background ember size (%)"] = "Arkaplan kor boyutu (%)",
    ["Background ember opacity (%)"] = "Arkaplan kor opaklığı (%)",
    ["Ability sparkle count"] = "Beceri ışıltı sayısı",
    ["Ability sparkle size (%)"] = "Beceri ışıltı boyutu (%)",
    ["Ability sparkle opacity (%)"] = "Beceri ışıltı opaklığı (%)",

    -- Portrait settle, fixed-position stat counters and centre-out dividers.
    ["Portrait and ring settle"] = "Portre ve çember yerleşimi",
    ["Reveal dividers"] = "Bölücüleri göster",
    ["Animated Elements"] = "Canlı elementler",
    ["Starburst opacity (%)"] = "Yıldız patlaması opaklığı (%)",
    ["Portrait pulse opacity (%)"] = "Portre nabız opaklığı (%)",
    ["Frame edge glow opacity (%)"] = "Çerçeve kenar parıltısı opaklığı (%)",
    ["Copy"] = "Kopyala",
    ["Press Ctrl+C to copy. The field clears afterward."] = "Kopyalamak için CTRL+C'ye bas. Alan kendinden temizlenecek.",

    -- Profile controls and sharing messages.
    ["Profile"] = "Profil",
    ["Save per Character"] = "Karaktere özel kayıt",
    ["Profile name"] = "Profil adı",
    ["Create profile"] = "Profil oluştur",
    ["Import / export"] = "İçe/Dışa aktar",
    ["Import profile"] = "İçe profil aktar",
    ["Export profile"] = "Dışa profil aktar",
    ["Changes are saved automatically."] = "Değişiklikler otomatik olarak kaydolur",
    ["Profile created."] = "Profil oluşturuldu.",
    ["Profile imported."] = "Profil içe aktarıldı.",
    ["Invalid profile string or profile name."] = "Bozuk profil dizesi veya adı.",
    ["Enter a unique profile name (up to 80 characters)."] = "Benzersiz bir profil adı gir (en fazla 80 karakter).",
    ["Imported profile"] = "İçe aktarılan profil",
    ["Press Ctrl+C to copy."] = "Kopyalamak için CTRL+C'ye bas",

    -- Profile-sharing window.
    ["Profile name (optional)"] = "Profil adı (opsiyonel)",
    ["Invalid profile string."] = "Yanlış profil dizesi.",
    ["Invalid profile settings."] = "Yanlış profil ayarları.",

    -- Profile management.
    ["Rename profile"] = "Profili yeniden adlandır",
    ["Delete profile"] = "Profili sil",
    ["Profile renamed."] = "Profil yeniden adlandırıldı.",
    ["Profile deleted."] = "Profil silindi.",
    ["Default profile cannot be renamed or deleted."] = "Varsayılan profil yeniden adlandırılamaz veya silinemez.",
    ["Profile not found."] = "Profil bulunamadı.",
    ["Profile limit reached (50)."] = "Profil limitine gelindi (50).",
    ["Delete profile \"%s\"?"] = "\"%s\" adlı profili sil?",
    ["Cancel"] = "İptal",
    ["Manage profiles"] = "Profilleri yönet",

    -- First-run setup.
    ["GLU First Time Setup"] = "GLU İlk Kurulum",
    ["Finish setup"] = "Kurulumu bitir",
    ["Change these choices anytime in Options."] = "Bu seçenekleri Ayarlardan her zaman değiştirebilirsin.",

    -- Setup shortcuts for pet training and motion.
    ["Show pet skills"] = "Evcil hayvan becerilerini göster",
    ["Enable animations"] = "Animasyonları etkinleştir",

    -- Setup heading.
    ["Welcome to GnomeLevelUp!"] = "GnomeLevelUp'a hoşgeldin!",

    -- Decorative effects master switch.
    ["Background animations"] = "Arkaplan animasyonları",

    -- Popup orientation, independent of Compact Layout.
    ["Horizontal layout"] = "Yatay düzen",
    ["Player 3D portrait"] = "3D oyuncu portresi",
    ["3D model rotation (degrees)"] = "3D model açısı",
    ["3D model depth"] = "3D model derinliği",
    ["3D model horizontal position"] = "3D model yatay pozisyonu",
    ["3D model vertical position"] = "3D model dikey pozisyonu",
    ["3D model scale (%)"] = "3D model boyutu (%)",
    ["3D mask size (%)"] = "3D model maske boyutu (%)",
    ["3D viewport size (%)"] = "3D model görüş boyutu (%)",
    ["Milestone Animations"] = "Dönüm Noktası Animasyonları",

    -- Milestone firework debug tuning.
    ["Firework size (%)"] = "Havai Fişek boyutu (%)",
    ["Firework opacity (%)"] = "Havai Fişek opaklığı (%)",

    -- Non-Modern content inset debug control.
    ["Frame inset (px)"] = "Çerçeve ek (piksel)",

    -- Optional popup finishing effects.
    ["Portrait ring glint"] = "Portre çerçeve ışıltısı",
    ["Closing animation"] = "Kapanma animasyonu",
    ["Screenshot milestones"] = "Dönüm Noktalarında Ekran Görüntüsü al",
    ["Portrait motes"] = "Portre zerreleri",
    ["Background motes"] = "Arkaplan zerreleri",
    ["3D Portraits may consume more memory."] = "3D Portreler daha fazla bellek kullanabilir.",

    -- Retail stat preferences and abbreviated number units.
    ["Shorten stat totals"] = "İstatistik toplamlarını kısalt",
    ["Relevant stats only"] = "Sadece önemli istatistikler",
    ["%sk"] = "%sB",
    ["%sm"] = "%sMn",
    ["%sb"] = "%sMr",

    -- Sound choices without an independent volume override.
    ["Uses game volume"] = "Oyun ses seviyesini kullanır",

    -- Personal-best level time comparison.
    ["Show faster leveling times"] = "Seviye atlama rekor sürelerini göster",
    ["Fastest level: %s"] = "En hızlı seviye atlama: %s",
    ["%dh %02dm %02ds"] = "%ds %02ddk %02dsn",
    ["%dm %02ds"] = "%ddk %02dsn",
    ["%ds"] = "%dsn",

    -- Max-level celebration and custom animation audio.
    ["Max Level Celebration"] = "En Yüksek Seviye Kutlaması",
    ["Time to max level: %s"] = "En yüksek seviyeye süre: %s",
    ["%dd %02dh %02dm %02ds"] = "%dg %02ds %02ddk %02dsn",
    ["Portrait impact sound"] = "Portre darbe sesi",
    ["Starburst sound"] = "Yıldız patlaması sesi",

    -- Level-time clock and record replacement.
    ["Time to Level: %s"] = "Seviye Atlama Süresi: %s",
    ["New fastest time!:"] = "Yeni rekor!:",
    ["New fastest time!: %s"] = "Yeni rekor!: %s",
    ["Glint finishing spark"] = "Işıltılı bitiş kıvılcımı",
    ["Portrait shine"] = "Portre ışıltısı",
    ["Ring surges"] = "Çember ani artışları",
    ["Max-level portrait sparks"] = "En yüksek seviye portre kıvılcımları",
    ["New Best Time!"] = "Yeni rekor!",
    ["Fastest Time: %s"] = "En hızlı süre: %s",
    ["Abbreviate stat names"] = "İstatistik isimlerini kısalt",
    ["%sM %sk"] = "%sMn %sb",
    ["Recorded level timers and best times reset for this character."] = "Bu karakter için kayıt edilmiş rekorlar ve seviye atlama süreleri sıfırlandı.",

    -- Classic Mode and first-time setup descriptions.
    ["Classic Mode"] = "Klasik Mod",
    ["Choose the language used by GLU."] = "GLU tarafından kullanılan dili seç.",
    ["Choose the popup background and frame style."] = "Açılır pencerenin arkaplanını ve çerçeve stilini seç.",
    ["Arrange portrait, stats and abilities side by side."] = "Portreyi, istatistikleri ve becerileri yan yana diz.",
    ["Choose the artwork shown in the portrait ring."] = "Portre çemberinde gösterilen görseli seç.",
    ["Show the level timer and celebrate new best times."] = "Seviye zamanlayıcısını göster ve yeni rekorları kutla.",
    ["Use a smaller vertical popup with less empty space."] = "Daha az boşluklu, daha küçük dikey bir pencere kullan.",
    ["Show Hunter pet skills and Warlock pet training."] = "Hunter evcil hayvan becerilerini ve Warlock şeytan eğitimini göster.",
    ["No decorative animations, similar to earlier GLU releases."] = "Dekoratif animasyon yok, eski GLU sürümlerine benzer.",
    ["Close the popup by right-clicking it."] = "Pencereyi sağ tıklayarak kapat.",
    ["Allow the popup to close while the pointer is over it."] = "İmleç üzerindeyken de pencerenin kapanmasına izin ver.",
    ["Use your class colour for popup accents and text."] = "Pencere vurguları ve yazıları için sınıf rengini kullan.",
    ["Choose the controller button symbols shown in hints."] = "İpuçlarında gösterilen kontrolcü tuş sembollerini seç.",
    ["Show weapon training available to your character."] = "Karakterinin öğrenebileceği silah eğitimlerini göster.",
    ["Show the money required to learn abilities."] = "Becerileri öğrenmek için gereken parayı göster.",
    ["Abbreviate large stat totals without changing gain counters."] = "Kazanım sayaçlarını değiştirmeden büyük istatistik toplamlarını kısalt.",
    ["Show only stats relevant to your current class and specialization."] = "Sadece mevcut sınıfın ve uzmanlığınla ilgili istatistikleri göster.",

    -- Independent typography and combined level-up summaries.
    ["Stat text size"] = "İstatistik yazı boyutu",
    ["Heading text size"] = "Başlık yazı boyutu",
    ["Time to Level text size"] = "Seviye Atlama Süresi yazı boyutu",
    ["Level %d - %d"] = "Seviye %d - %d",
    ["Time for %d levels: %s"] = "%d seviye için süre: %s",

    -- Optional secondary-stat page. Values come from the selected client flavour.
    ["Show secondary stats"] = "İkincil istatistikleri göster",
    ["Secondary Stats"] = "İkincil İstatistikler",
    ["Replace primary stats with secondary stats halfway through the popup."] = "Pencerenin yarısında birincil istatistikleri ikincil istatistiklerle değiştir.",
    ["Crit. Strike"] = "Kritik Vuruş",
    ["Haste"] = "Hız",
    ["Mastery"] = "Ustalık",
    ["Versatility"] = "Çok Yönlülük",
    ["Hit Chance"] = "İsabet Şansı",
    ["Expertise"] = "Uzmanlık",
    ["Attack Power"] = "Saldırı Gücü",
    ["Ranged Attack Power"] = "Menzilli Saldırı Gücü",
    ["Spell Power"] = "Büyü Gücü",
    ["Healing Power"] = "İyileştirme Gücü",
    ["Armor"] = "Zırh",
    ["Defense"] = "Savunma",
    ["Dodge"] = "Kaçınma",
    ["Parry"] = "Savuşturma",
    ["Block"] = "Bloklama",
    ["Armor Penetration"] = "Zırh Delme",
    ["Mana per 5 sec"] = "5 sn'de Mana",

    -- Shared descriptions for controller and standard Options.
    ["Choose the artwork around the portrait."] = "Portrenin etrafındaki görseli seç.",
    ["Choose artwork for textured themes."] = "Desenli temalar için görsel seç.",
    ["Stretch or tile the background artwork."] = "Arkaplan görselini uzat veya döşe.",
    ["Adjust how dark the background appears."] = "Arkaplanın ne kadar koyu görüneceğini ayarla.",
    ["Seconds the popup stays visible after its entrance."] = "Pencerenin girişinden sonra ekranda kalacağı süre (saniye).",
    ["Resize the whole popup in the current layout."] = "Mevcut düzende tüm pencereyi yeniden boyutlandır.",
    ["Resize this text while keeping long lines inside the frame."] = "Uzun satırları çerçeve içinde tutarak bu yazıyı yeniden boyutlandır.",
    ["Prevent dragging the popup to a new position."] = "Pencerenin sürüklenerek yeni bir konuma taşınmasını engelle.",
    ["Show a test popup without changing level history."] = "Seviye geçmişini değiştirmeden bir deneme penceresi göster.",
    ["Restore default appearance settings."] = "Varsayılan görünüm ayarlarını geri yükle.",
    ["Enable or disable the GLU level-up popup."] = "GLU seviye atlama penceresini etkinleştir veya devre dışı bırak.",
    ["Hide Blizzard's visual level-up notification."] = "Blizzard'ın görsel seviye atlama bildirimini gizle.",
    ["Delay the popup until combat ends."] = "Pencereyi mücadele bitene kadar ertele.",
    ["Show the GLU shortcut on the minimap."] = "GLU kısayolunu mini-haritada göster.",
    ["Let clicks pass through the popup to the game."] = "Tıklamaların pencereden geçip oyuna ulaşmasına izin ver.",
    ["Choose how high this window sits above other interface elements."] = "Bu pencerenin diğer arayüz elemanlarının ne kadar üstünde duracağını seç.",
    ["Align stat labels, totals, arrows and gains in shared columns."] = "İstatistik isimlerini, toplamları, okları ve kazanımları ortak sütunlarda hizala.",
    ["Use short stat labels, including secondary stats."] = "İkincil istatistikler dahil kısa istatistik isimleri kullan.",
    ["Take a screenshot when a real level-up matches the selected milestone interval."] = "Gerçek bir seviye atlama seçilen dönüm noktası aralığına denk geldiğinde ekran görüntüsü al.",
    ["Save available training information when visiting trainers."] = "Eğitmenleri ziyaret ederken mevcut eğitim bilgilerini kaydet.",
    ["Include profession training in trainer scans."] = "Eğitmen taramalarına meslek eğitimlerini de ekle.",
    ["Show unlocks from the gained level instead of earlier levels."] = "Önceki seviyeler yerine sadece kazanılan seviyede açılanları göster.",
    ["Hide rank upgrades and show only new abilities."] = "Rütbe yükseltmelerini gizle ve sadece yeni becerileri göster.",
    ["Include training abilities for your character's pet."] = "Karakterinin evcil hayvanı için eğitim becerilerini de ekle.",
    ["Show grimoires for your currently summoned pet."] = "Şu an çağrılmış şeytanın için büyü kitaplarını göster.",
    ["Scroll long ability lists sideways instead of adding more rows."] = "Uzun beceri listelerini yeni satır eklemek yerine yana kaydır.",
    ["Play the selected replacement sound on level-up."] = "Seviye atlamada seçilen yedek sesi oynat.",
    ["Silence Blizzard's ding when using a replacement sound."] = "Yedek ses kullanırken Blizzard'ın seviye atlama sesini kapat.",
    ["Choose a level-up sound; Default keeps Blizzard audio unchanged."] = "Bir seviye atlama sesi seç; Varsayılan, Blizzard sesini değiştirmez.",
    ["Choose which game audio channel plays GLU sounds."] = "GLU seslerini hangi oyun ses kanalının oynatacağını seç.",
    ["Adjust GLU sound volume where the client supports it."] = "İstemci destekliyorsa GLU ses seviyesini ayarla.",
    ["Preview the selected sound."] = "Seçilen sesi önizle.",
    ["Add celebration effects when crossing a ten-level milestone."] = "On seviyelik bir dönüm noktasına ulaşıldığında kutlama efektleri ekle.",
    ["Add celebration effects when reaching the level cap."] = "En yüksek seviyeye ulaşıldığında kutlama efektleri ekle.",
    ["Play the portrait pulse and starburst during the entrance."] = "Giriş sırasında portre nabzını ve yıldız patlamasını oynat.",
    ["Make newly learned ability icons shine."] = "Yeni öğrenilen beceri ikonlarını parlat.",
    ["Animate stat totals and highlight their changes."] = "İstatistik toplamlarını canlandır ve değişikliklerini vurgula.",
    ["Show decorative particles around the portrait."] = "Portrenin etrafında dekoratif parçacıklar göster.",
    ["Show drifting particles behind the popup content."] = "Pencere içeriğinin arkasında süzülen parçacıklar göster.",
    ["Animate a glow around textured frame edges."] = "Desenli çerçeve kenarlarında parıltı animasyonu oynat.",
    ["Let the portrait ring settle into place during the entrance."] = "Giriş sırasında portre çemberinin yerine oturmasını sağla.",
    ["Animate the section divider lines."] = "Bölüm bölücü çizgilerini canlandır.",
    ["Sweep a bright glint around the portrait ring."] = "Portre çemberinin etrafında parlak bir ışıltı gezdir.",
    ["Choose the direction stat rows slide in from."] = "İstatistik satırlarının hangi yönden kayarak geleceğini seç.",
    ["Change animation speed without changing display duration."] = "Gösterim süresini değiştirmeden animasyon hızını değiştir.",
    ["Add shadows and glow behind popup text."] = "Pencere yazılarının arkasına gölge ve parıltı ekle.",
    ["Use a separate selected profile for this character."] = "Bu karakter için ayrı bir profil seçimi kullan.",
    ["Choose the settings profile to use."] = "Kullanılacak ayar profilini seç.",
    ["Remove scanned trainer data; bundled trainer lists remain."] = "Taranan eğitmen verilerini kaldır; addon ile gelen eğitmen listeleri kalır.",
    ["Restore default addon settings."] = "Varsayılan addon ayarlarını geri yükle.",
    ["Open controls to create, rename or delete profiles."] = "Profil oluşturma, yeniden adlandırma ve silme kontrollerini aç.",
    ["Reload the interface to apply pending changes."] = "Bekleyen değişiklikleri uygulamak için arayüzü yeniden yükle.",
    ["Share settings by copying a profile code."] = "Bir profil kodu kopyalayarak ayarlarını paylaş.",
    ["Choose the font used by popup text."] = "Pencere yazılarında kullanılan fontu seç.",
    ["Pause a test popup's timeout only while Options is open."] = "Deneme penceresinin süresini sadece Ayarlar açıkken duraklat.",

    -- Minimap preview shortcut.
    ["Middle-click: Preview Level-Up"] = "Orta tık: Seviye atlama önizle",

    -- Version 1.5.2 timing and replay controls.
    ["Switch to secondary stats at"] = "İkincil istatistiklere geçiş noktası",
    ["Choose the percentage of display time spent on primary stats."] = "Gösterim süresinin yüzde kaçının birincil istatistiklere ayrılacağını seç.",
    ["Replace primary stats with secondary stats during the popup."] = "Pencere sırasında birincil istatistikleri ikincil istatistiklerle değiştir.",
    ["Right-click: Replay last level-up"] = "Sağ tık: Son seviye atlamayı tekrar oynat",
    ["No recorded level-up to replay yet."] = "Tekrar oynatılacak kayıtlı bir seviye atlama henüz yok.",

    -- Complete main-menu help and expanded animation descriptions.
    ["Adjust the space between popup sections."] = "Pencere bölümleri arasındaki boşluğu ayarla.",
    ["Compare trainer services with the bundled catalogue and offer a report when they differ."] = "Eğitmen hizmetlerini addon ile gelen katalogla karşılaştır ve farklılık olduğunda rapor öner.",
    ["Open saved trainer differences and instructions for exporting a report."] = "Kaydedilen eğitmen farklılıklarını ve rapor dışa aktarma talimatlarını aç.",
    ["Include available Warlock grimoires for every demon instead of only the active pet."] = "Sadece aktif şeytan yerine her şeytan için mevcut Warlock büyü kitaplarını göster.",
    ["Enter an audio path, kit:888 for a SoundKit ID, or file:569593 (or just 569593) for a FileDataID. For your own OGG or MP3, store it in Interface, such as Interface\\MySounds\\ding.ogg, and restart WoW. Theme addons and addons using LibSharedMedia can also provide sounds."] = "Bir ses yolu, SoundKit ID için kit:888 veya FileDataID için file:569593 (ya da yalnızca 569593) gir. Kendi OGG veya MP3 dosyanı Interface\\MySounds\\ding.ogg gibi Interface içinde sakla ve WoW'u yeniden başlat. Tema addonları ve LibSharedMedia kullanan addonlar da ses sağlayabilir.",
    ["Show advanced tuning controls, test commands and performance counters."] = "Gelişmiş ayar kontrollerini, test komutlarını ve performans sayaçlarını göster.",
    ["Print measured addon timings in chat. Debug mode must be enabled to collect them."] = "Ölçülen addon sürelerini sohbete yazdır. Toplanabilmeleri için hata ayıklama modu etkin olmalı.",
    ["Clear performance counters before measuring another popup."] = "Başka bir pencereyi ölçmeden önce performans sayaçlarını temizle.",
    ["Choose automatic client detection or force Retail or Forever rules."] = "Otomatik istemci algılamayı seç ya da Retail veya Forever kurallarını zorla.",
    ["Update the displayed trainer-cache information."] = "Gösterilen eğitmen önbelleği bilgilerini güncelle.",
    ["Enter a name to create a profile or rename the current one."] = "Profil oluşturmak veya mevcut profili yeniden adlandırmak için bir ad gir.",
    ["Save the current options as a new profile with the entered name."] = "Mevcut ayarları girilen adla yeni bir profil olarak kaydet.",
    ["Rename the selected profile. The Default profile cannot be renamed."] = "Seçili profili yeniden adlandır. Varsayılan profil yeniden adlandırılamaz.",
    ["Delete the selected profile after confirmation. The Default profile cannot be deleted."] = "Seçili profili onaydan sonra sil. Varsayılan profil silinemez.",
    ["Restore all options to their defaults; recorded level times and trainer reports remain."] = "Tüm ayarları varsayılanlara döndür; kayıtlı seviye süreleri ve eğitmen raporları korunur.",
    ["Move the 3D portrait closer to or farther from the camera."] = "3D portreyi kameraya yaklaştır veya uzaklaştır.",
    ["Move the 3D portrait left or right inside its viewport."] = "3D portreyi görüş alanı içinde sola veya sağa kaydır.",
    ["Move the 3D portrait up or down inside its viewport."] = "3D portreyi görüş alanı içinde yukarı veya aşağı kaydır.",
    ["Turn the 3D portrait around its vertical axis."] = "3D portreyi dikey ekseni etrafında döndür.",
    ["Change the size of the 3D character model."] = "3D karakter modelinin boyutunu değiştir.",
    ["Change the circular mask that clips the 3D portrait."] = "3D portreyi kırpan dairesel maskeyi değiştir.",
    ["Change the 3D rendering area around the portrait."] = "Portrenin etrafındaki 3D görüntü alanını değiştir.",
    ["Resize the ring artwork without resizing the portrait."] = "Portreyi yeniden boyutlandırmadan çember görselini yeniden boyutlandır.",
    ["Move the ring artwork left or right."] = "Çember görselini sola veya sağa kaydır.",
    ["Move the ring artwork up or down."] = "Çember görselini yukarı veya aşağı kaydır.",
    ["Adjust the empty inset between textured borders and popup content."] = "Desenli kenarlar ile pencere içeriği arasındaki boşluğu ayarla.",
    ["Mirror this frame piece horizontally."] = "Bu çerçeve parçasını yatay olarak aynala.",
    ["Mirror this frame piece vertically."] = "Bu çerçeve parçasını dikey olarak aynala.",
    ["Change the colour of the named popup element. Class colours may override accent colours."] = "Adı geçen pencere elemanının rengini değiştir. Sınıf renkleri vurgu renklerinin yerine geçebilir.",
    ["Tint this individual frame piece."] = "Bu çerçeve parçasını ayrı olarak renklendir.",
    ["Rotate this individual frame piece."] = "Bu çerçeve parçasını ayrı olarak döndür.",
    ["Set the number of particles for this effect. Zero hides them."] = "Bu efektin parçacık sayısını ayarla. Sıfır, parçacıkları gizler.",
    ["Resize this effect's particles as a percentage of their normal size."] = "Bu efektin parçacıklarını normal boyutlarının yüzdesi olarak yeniden boyutlandır.",
    ["Set how opaque this effect's particles appear. Zero makes them invisible."] = "Bu efektin parçacıklarının ne kadar opak görüneceğini ayarla. Sıfır, onları görünmez yapar.",
    ["Set the opacity of the named animation. Zero makes it invisible."] = "Adı geçen animasyonun opaklığını ayarla. Sıfır, onu görünmez yapar.",
    ["Play a sound when this animation fires. Enter a WoW sound file ID; 0 silences this cue."] = "Bu animasyon tetiklendiğinde bir ses oynat. Bir WoW ses dosyası ID'si gir; 0 bu sesi kapatır.",
    ["Celebrate each ten-level milestone with portrait anticipation, brighter accents and extra stat effects. Classic Mode disables this flair."] = "Her on seviyelik dönüm noktasını portre beklentisi, daha parlak vurgular ve ekstra istatistik efektleriyle kutla. Klasik Mod bu süslemeyi kapatır.",
    ["At the level cap, add curved class-coloured fireworks, portrait-ring sparks and stronger background motes. Classic Mode disables these effects."] = "En yüksek seviyede kavisli, sınıf renginde havai fişekler, portre çemberi kıvılcımları ve daha güçlü arkaplan zerreleri ekle. Klasik Mod bu efektleri kapatır.",
    ["Pulse the portrait ring, then reveal a growing starburst behind the portrait. Milestones and max level also add a repeating portrait shine."] = "Portre çemberini nabız gibi attır, ardından portrenin arkasında büyüyen bir yıldız patlaması göster. Dönüm noktaları ve en yüksek seviye ayrıca tekrarlanan bir portre ışıltısı ekler.",
    ["Add a reveal shine, glow and twinkling sparks to newly learned ability icons. Rank upgrades remain unhighlighted."] = "Yeni öğrenilen beceri ikonlarına açılım parıltısı, ışıma ve göz kırpan kıvılcımlar ekle. Rütbe yükseltmeleri vurgulanmaz.",
    ["Count stat totals up from their old values, then flash the changed numbers. Milestones also add sparks when counting finishes."] = "İstatistik toplamlarını eski değerlerinden yukarı doğru say, ardından değişen sayıları parlat. Dönüm noktaları ayrıca sayma bittiğinde kıvılcım ekler.",
    ["Release small drifting lights around the portrait after its starburst. Requires Portrait pulse and starburst."] = "Yıldız patlamasından sonra portrenin etrafına küçük süzülen ışıklar bırak. Portre nabzı ve yıldız patlaması gerektirir.",
    ["Show rising particles behind the popup. Milestones and max level increase their density; max level also speeds them up."] = "Pencerenin arkasında yükselen parçacıklar göster. Dönüm noktaları ve en yüksek seviye yoğunluklarını artırır; en yüksek seviye ayrıca onları hızlandırır.",
    ["Sweep a fading glow along textured frame edges during the opening. This effect is unavailable with Modern."] = "Açılış sırasında desenli çerçeve kenarları boyunca sönen bir parıltı gezdir. Bu efekt Modern ile kullanılamaz.",
    ["Start the portrait slightly enlarged, then ease it back to normal size. Milestones also add a brief anticipation flash."] = "Portreyi biraz büyütülmüş başlat, ardından yavaşça normal boyutuna döndür. Dönüm noktaları ayrıca kısa bir beklenti parlaması ekler.",
    ["Expand the section divider lines as each section enters. Classic Mode keeps the text transitions but disables this decorative reveal."] = "Her bölüm girerken bölüm bölücü çizgilerini genişlet. Klasik Mod yazı geçişlerini korur ama bu dekoratif açılımı kapatır.",
    ["Sweep a bright spark around the portrait ring, ending in a larger fading flare. Max level enlarges and flickers the finishing spark."] = "Portre çemberinin etrafında parlak bir kıvılcım gezdir ve daha büyük, sönen bir parlamayla bitir. En yüksek seviye bitiş kıvılcımını büyütür ve titretir.",

    -- Trellis theme and independent frame selector.
    ["Trellis"] = "Kafes",

    -- Flat background selector.
    ["Solid Colour"] = "Düz Renk",

    -- Background colour/alpha picker help.
    ["Choose the background colour and transparency. Solid Colour uses this colour directly."] = "Arkaplan rengini ve saydamlığını seç. Düz Renk bu rengi doğrudan kullanır.",

    -- Marine background selector.
    ["Coral"] = "Mercan",

    -- Scratched stone background selector.
    ["Scratched Stone"] = "Çizik Taş",

    -- Independent asset hue preferences and selected-theme reset.
    ["Reset Theme Hues"] = "Tema Tonlarını Sıfırla",
    ["Restore the selected background, frame and portrait ring to their default hues. Other saved hue preferences are kept."] = "Seçili arkaplanı, çerçeveyi ve portre çemberini varsayılan tonlarına döndür. Diğer kayıtlı ton tercihleri korunur.",

    -- Atlas background and fill mode label.
    ["Background Fill Mode"] = "Arkaplan Doldurma Modu",

    -- Describe the distinct fill behaviours.
    ["Choose Fill to preserve proportions and crop excess, Stretch to resize to the frame, or Tile to repeat the artwork."] = "Oranları koruyup taşan kısmı kırpmak için Doldur'u, çerçeveye sığdırmak için Uzat'ı, görseli tekrarlamak için Döşeme'yi seç.",

    -- Background-only names; faction theme/frame names remain unchanged.
    ["Alliance Brick"] = "Alliance Tuğlası",

    -- Debug-only Options memory readout.
    ["Memory: %s"] = "Bellek: %s",
    ["Memory: unavailable"] = "Bellek: müsait değil",

    -- Profiling is independent of debug commands and disabled after reload.
    ["Performance profiling enabled."] = "Performans profilleme etkinleştirildi.",
    ["Performance profiling disabled."] = "Performans profilleme devre dışı bırakıldı.",
    ["Profiling is off. Use /glu perf on to record measurements."] = "Profilleme kapalı. Ölçüm kaydetmek için /glu perf on kullan.",

    -- Profiling command help retains literal slash commands.
    ["  /glu perf on|off   - start or stop performance profiling (off after reload)"] = "  /glu perf on|off   - performans profillemeyi başlat veya durdur (yeniden yüklemeden sonra kapanır)",
    ["  /glu perf          - print recorded performance diagnostics"] = "  /glu perf          - kaydedilen performans tanılamalarını yazdır",

    -- Level history, account comparisons and temporary debug samples.
    ["Level History"] = "Seviye Geçmişi",
    ["Compare account-wide bests"] = "Hesap genelindeki rekorları karşılaştır",
    ["Compare new level times with your fastest recorded level across characters in the same game mode."] = "Yeni seviye sürelerini aynı oyun modundaki karakterlerinin en hızlı kayıtlı seviyesiyle karşılaştır.",
    ["Character"] = "Karakter",
    ["Choose a character whose recorded level times you want to view."] = "Kayıtlı seviye sürelerini görmek istediğin karakteri seç.",
    ["History mode"] = "Geçmiş modu",
    ["View Retail or Forever history. Records are kept separate."] = "Retail veya Forever geçmişini görüntüle. Kayıtlar ayrı tutulur.",
    ["Reset this character's times"] = "Bu karakterin sürelerini sıfırla",
    ["Clear this character's recorded times and bests in both game modes. Other characters are kept."] = "Bu karakterin kayıtlı sürelerini ve rekorlarını iki oyun modunda da temizle. Diğer karakterler korunur.",
    ["Fill sample times (20h)"] = "Örnek süreleri doldur (20 sa)",
    ["Fill every level with temporary 20-hour times. New records replace the samples; existing history is not overwritten."] = "Her seviyeyi geçici 20 saatlik sürelerle doldur. Yeni kayıtlar örneklerin yerini alır; mevcut geçmişin üzerine yazılmaz.",
    ["Clear sample history"] = "Örnek geçmişi temizle",
    ["Remove the temporary sample times and show real records again."] = "Geçici örnek süreleri kaldır ve gerçek kayıtları tekrar göster.",
    ["Only characters with recorded level times are listed. Missing levels are shown as a dash."] = "Sadece kayıtlı seviye süresi olan karakterler listelenir. Eksik seviyeler tire olarak gösterilir.",
    ["Sample history (not saved)"] = "Örnek geçmiş (kaydedilmez)",
    ["Recorded: %d / %d"] = "Kaydedilen: %d / %d",
    ["Total: %s"] = "Toplam: %s",
    ["Recorded time"] = "Kayıtlı süre",
    ["Personal best"] = "Kişisel rekor",
    ["Account best"] = "Hesap rekoru",
    ["Review recorded level times and your best times across characters. Hover a row to see which character set the personal best."] = "Kayıtlı seviye sürelerini ve karakterlerin arasındaki rekorlarını incele. Kişisel rekoru hangi karakterin kırdığını görmek için bir satırın üzerine gel.",

    -- Configurable milestone intervals.
    ["Milestone interval"] = "Dönüm noktası aralığı",
    ["Every 5 levels"] = "Her 5 seviyede",
    ["Every 10 levels"] = "Her 10 seviyede",
    ["Every 20 levels"] = "Her 20 seviyede",
    ["Choose how often milestone animations and screenshots trigger. Max-level animations use their own toggle."] = "Dönüm noktası animasyonlarının ve ekran görüntülerinin ne sıklıkla tetikleneceğini seç. En yüksek seviye animasyonlarının kendi ayarı vardır.",
    ["Add celebration effects at the selected milestone interval."] = "Seçilen dönüm noktası aralığında kutlama efektleri ekle.",
    ["Celebrate the selected milestone interval with portrait anticipation, brighter accents and extra stat effects. Classic Mode disables this flair."] = "Seçilen dönüm noktası aralığını portre beklentisi, daha parlak vurgular ve ekstra istatistik efektleriyle kutla. Klasik Mod bu süslemeyi kapatır.",

    -- Recovery instructions for popup, audio and profile-sharing failures.
    ["Could not prepare the level-up popup. Try /reload. If it happens again, report this error: %s"] = "Seviye atlama penceresi hazırlanamadı. /reload dene. Tekrar olursa bu hatayı bildir: %s",
    ["Could not play the selected sound. Choose another sound in Options > Sound. Details: %s"] = "Seçilen ses oynatılamadı. Ayarlar > Ses bölümünden başka bir ses seç. Detaylar: %s",
    ["The level-up popup could not be shown. Try /reload. If it happens again, report the error above."] = "Seviye atlama penceresi gösterilemedi. /reload dene. Tekrar olursa yukarıdaki hatayı bildir.",
    ["Paste the complete GLU profile export, then try again."] = "GLU profil dışa aktarımının tamamını yapıştır, sonra tekrar dene.",
    ["Export the profile again from an up-to-date GLU installation."] = "Profili güncel bir GLU kurulumundan tekrar dışa aktar.",
    ["Ability Cost Size"] = "Beceri Ücreti Boyutu",
    ["Adjust the size of ability prices for the current layout."] = "Mevcut düzen için beceri ücretlerinin boyutunu ayarla.",
    ["Learning cost: %s"] = "Öğrenim ücreti: %s",
    ["%d abilities"] = "%d beceri",
    ["Show a test popup without changing level history. Right-click to choose the number of abilities."] = "Seviye geçmişini değiştirmeden bir deneme penceresi göster. Beceri sayısını seçmek için sağ tıkla.",
    ["Show prices in tooltips"] = "Ücretleri ipuçlarında göster",
    ["Show full learning costs when hovering over abilities."] = "Becerilerin üzerine gelindiğinde tam öğrenim ücretlerini göster.",
    ["Special Thanks"] = "Özel Teşekkürler",
    ["Stat capture failed: Expected stat changes were still missing after retrying."] = "İstatistik yakalama başarısız: Tekrar denendikten sonra da beklenen istatistik değişiklikleri eksikti.",
    ["3D Portrait render failed: The player model did not load in time."] = "3D Portre oluşturulamadı: Oyuncu modeli zamanında yüklenmedi.",
    ["3D Portrait render failed: Could not assign the player model."] = "3D Portre oluşturulamadı: Oyuncu modeli atanamadı.",
    ["Theme sound"] = "Tema sesi",
    ["Idle motes sound"] = "Boşta zerre sesi",
    ["Fireworks sound"] = "Havai fişek sesi",
    ["Fade-in sound"] = "Belirme sesi",
    ["Fade-out sound"] = "Kaybolma sesi",
    ["Enter a WoW sound file ID to override this cue. Enter 0 to clear the override."] = "Bu sesi değiştirmek için bir WoW ses dosyası ID'si gir. Değişikliği kaldırmak için 0 gir.",
    ["Use Theme Sounds"] = "Tema Seslerini Kullan",
    ["Play the theme's animation sounds without changing your level-up sound."] = "Seviye atlama sesini değiştirmeden temanın animasyon seslerini oynat.",
    ["Class-coloured portrait background"] = "Sınıf renginde portre arkaplanı",
    ["Fill the background behind the 3D player portrait with your class colour."] = "3D oyuncu portresinin arkasını sınıf renginle doldur.",
    ["Stat glint sound"] = "İstatistik ışıltı sesi",
    ["Screenshot every level"] = "Her seviyede ekran görüntüsü al",
    ["Take a screenshot after every real level-up."] = "Her gerçek seviye atlamadan sonra ekran görüntüsü al.",
    ["Could not save the level-up screenshot."] = "Seviye atlama ekran görüntüsü kaydedilemedi.",

    -- Core stat names and shared option values.
    ["Strength"] = "Kuvvet",
    ["Agility"] = "Çeviklik",
    ["Stamina"] = "Dayanıklılık",
    ["Intellect"] = "Zeka",
    ["Spirit"] = "Ruh",
    ["Level"] = "Seviye",
    ["Health"] = "Can",
    ["Mana"] = "Mana",
    ["Default"] = "Varsayılan",
    ["%d pt"] = "%d pt",
    ["Rage"] = "Öfke",
    ["Energy"] = "Enerji",
    ["Focus"] = "Odak",
    ["Runic Power"] = "Rün Gücü",
    ["Power"] = "Güç",

    -- Debug reports stay available to players with debug mode off.
    ["%s error has occurred, please type /glu debugreport and send the information to me!"] = "%s hatası oluştu, lütfen /glu debugreport yaz ve bilgileri bana ilet!",
    ["Debug report"] = "Hata raporu",
    ["No GnomeLevelUp errors have been recorded."] = "Hiç GnomeLevelUp hatası kaydedilmedi.",
    ["Stat capture"] = "İstatistik yakalama",
    ["3D portrait rendering"] = "3D portre oluşturma",
    ["Level-up popup"] = "Seviye atlama penceresi",
    ["Screenshot"] = "Ekran Görüntüsü",

    -- Complete trainer price reporting and clearing saved reports.
    ["Complete trainer reporting"] = "Tam eğitmen raporlama",
    ["Record every readable class trainer price while debug mode is enabled. Export the offered prices with /glu trainerreport."] = "Hata ayıklama modu etkinken okunabilen her sınıf eğitmeni ücretini kaydet. Sunulan ücretleri /glu trainerreport ile dışa aktar.",
    ["Clear all"] = "Tümünü temizle",
    ["Weather motes"] = "Hava durumu parçacıkları",
    ["Match the current weather behind the popup. Replaces Background motes and adds low haze in heavy rain, snow or sandstorms."] = "Pencerenin arkasında mevcut hava durumunu gösterir. Arka plan parçacıklarının yerini alır ve şiddetli yağmur, kar veya kum fırtınasında alt kısma sis ekler.",
    ["Show level timeline"] = "Seviye çizelgesini göster",
    ["Timeline skills per level"] = "Seviye başına yetenek",
    ["Pin level-up popup"] = "Seviye atlama penceresini sabitle",
    ["Unpin level-up popup"] = "Seviye atlama penceresini serbest bırak",
    ["Preview paused by Options."] = "Önizleme seçenekler tarafından duraklatıldı.",
    ["Look ahead for timeline abilities"] = "Çizelgede sonraki yetenekleri göster",
    ["Timeline Steps"] = "Çizelge adımları",
    ["Timeline opacity"] = "Çizelge opaklığı",
    ["Timeline colour"] = "Çizelge rengi",
    ["Use class colour for timeline"] = "Çizelgede sınıf rengini kullan",
    ["Show progress between levels and upcoming abilities below the popup."] = "Pencerenin altında seviye ilerlemesini ve yaklaşan yetenekleri gösterir.",
    ["Set how many ability icons to show at each timeline marker."] = "Her çizelge işaretinde kaç yetenek simgesi gösterileceğini ayarlar.",
    ["If the last timeline level has no abilities, show the next level with unlocks beneath it."] = "Çizelgedeki son seviyede yetenek yoksa, yetenek açan bir sonraki seviyeyi onun altında göster.",
    ["Choose how many levels are visible on the timeline."] = "Çizelgede kaç seviye gösterileceğini seçin.",
    ["Adjust the opacity of the timeline below the popup."] = "Pencerenin altındaki çizelgenin opaklığını ayarlar.",
    ["Choose a custom colour for the timeline."] = "Çizelge için özel bir renk seçer.",
    ["Use your class colour for the timeline."] = "Çizelgede sınıf rengini kullanır.",
} end)

RegisterLocaleBuilder("trTR", function() return { ["Reset debug settings"] = "Hata ayıklama ayarlarını sıfırla" } end)

RegisterLocaleBuilder("trTR", function() return { ["Force 2D portraits in Druid forms"] = "Druid biçimlerinde 2B portreleri zorla", ["Use a 2D portrait while transformed and restore the selected portrait when leaving form."] = "Dönüşüm sırasında 2B portre kullanır ve biçimden çıkınca seçili portreyi geri yükler." } end)

RegisterLocaleBuilder("trTR", function() return { ["Show saved Beast Training skills"] = "Kayıtlı hayvan eğitimi becerilerini göster", ["Experimental feature; may cause issues. Show unlearned skills from your current pet's saved Beast Training list. Open Beast Training to refresh it; saved availability may be out of date and newly available skills may be missing."] = "Deneysel özellik; sorunlara yol açabilir. Mevcut yoldaşın kayıtlı eğitim listesindeki öğrenilmemiş becerileri gösterir. Güncellemek için hayvan eğitimini aç; kayıtlı uygunluk bilgisi eski olabilir ve yeni beceriler eksik kalabilir." } end)

RegisterLocaleBuilder("trTR", function() return { ["Restore Debug tuning, including saved portrait adjustments, particles, sound overrides and texture adjustments. Recorded times and reports are kept. Debug mode stays enabled."] = "Kayıtlı portre, parçacık, ses ve doku ayarları dahil hata ayıklama ayarlarını sıfırlar. Süreler ve raporlar korunur. Hata ayıklama modu açık kalır." } end)

RegisterLocaleBuilder("trTR", function() return { ["Saved Beast Training"] = "Kayıtlı Hayvan Eğitimi", ["Last refreshed: %s"] = "Son yenileme: %s", ["Last refreshed: unknown"] = "Son yenileme: bilinmiyor", ["Open Beast Training to refresh this list."] = "Bu listeyi yenilemek için Hayvan Eğitimi penceresini aç." } end)

RegisterLocaleBuilder("trTR", function() return { ["Total played: %s"] = "Toplam oynama süresi: %s" } end)

RegisterLocaleBuilder("trTR", function() return {
    ["General"] = "Genel",
    ["Layout"] = "Yerleşim",
    ["3D portrait controls"] = "3B portre kontrolleri",
    ["Level timeline"] = "Seviye zaman çizelgesi",
    ["Effects"] = "Efektler",
    ["Controls"] = "Kontroller",
    ["Screenshots"] = "Ekran görüntüleri",
    ["Costs"] = "Maliyetler",
    ["Filters"] = "Filtreler",
    ["Particles"] = "Parçacıklar",
    ["Reports"] = "Raporlar",
    ["Records"] = "Rekorlar",
    ["Expand or collapse this section."] = "Bu bölümü genişlet veya daralt.",
} end)

RegisterLocaleBuilder("trTR", function() return {
    ["Separate settings for each Druid form"] = "Her Druid formu için ayrı ayarlar",
    ["Save separate 3D portrait adjustments for each Druid form on this character. Disable forced 2D portraits to use this option."] = "Bu karakterin her Druid formu için ayrı 3B portre ayarları kaydeder. Bu seçeneği kullanmak için zorunlu 2B portreleri kapatın.",
} end)

RegisterLocaleBuilder("trTR", function() return { ["%d skills left to train"] = "Öğrenilecek %d yetenek kaldı" } end)

RegisterLocaleBuilder("trTR", function() return {
    ["Show untrained skill count"] = "Öğrenilmemiş yetenek sayısını göster",
    ["Show remaining class training on the minimap button. Counts above nine display as 9+."] = "Mini harita düğmesinde öğrenilecek sınıf yeteneklerini gösterir. Dokuzdan büyük sayılar 9+ olarak görünür.",
} end)

RegisterLocaleBuilder("trTR", function() return { ["Theme and layout"] = "Tema ve yerleşim" } end)

RegisterLocaleBuilder("trTR", function() return {
    ["Click to reveal abilities"] = "Yetenekleri tıklayarak açığa çıkar",
    ["Click to reveal this ability"] = "Bu yeteneği açığa çıkarmak için tıkla",
    ["Hide abilities in boxes until clicked, with a bigger reveal for new skills. Keeps the popup open until all boxes are revealed. Unavailable with click-through enabled."] = "Yetenekleri tıklanana kadar sandıklarda gizler; yeni yetenekler daha gösterişli bir efektle açılır. Tüm sandıklar açılana kadar pencere açık kalır. Tıklama geçişi açıkken kullanılamaz.",
} end)

RegisterLocaleBuilder("trTR", function() return {
    ["Mouseover to reveal abilities"] = "Üzerine gelince yetenekleri açığa çıkar",
    ["Hide abilities in boxes and play their reveal when the mouse moves over them. Keeps the popup open until all boxes are revealed. Unavailable with click-through enabled."] = "Yetenekleri sandıklarda gizler ve fare üzerine geldiğinde açılma efektini oynatır. Tüm sandıklar açılana kadar pencere açık kalır. Tıklama geçişi açıkken kullanılamaz.",
} end)

RegisterLocaleBuilder("trTR", function() return {
    ["Reveal new skill sound"] = "Yeni yetenek açılma sesi",
    ["Reveal new rank sound"] = "Yeni kademe açılma sesi",
} end)

RegisterLocaleBuilder("trTR", function() return {
    ["Enter one or more WoW sound file IDs, separated by commas. A random sound plays each time. Enter 0 to clear the override."] = "Virgülle ayrılmış bir veya daha fazla WoW ses dosyası kimliği girin. Her tetiklenmede rastgele bir ses çalınır. Geçersiz kılmayı temizlemek için 0 girin.",
} end)

RegisterLocaleBuilder("trTR", function() return {
    ["Use GLU Sounds"] = "GLU seslerini kullan",
    ["Play GLU's animation sounds without changing your level-up sound."] = "Seviye atlama sesinizi değiştirmeden GLU animasyon seslerini çalar.",
} end)

RegisterLocaleBuilder("trTR", function() return { ["Unrevealed ability"] = "Açılmamış yetenek" } end)

RegisterLocaleBuilder("trTR", function() return {
    ["Effect volume"] = "Efekt ses düzeyi",
    ["Reveal volume"] = "Açılma ses düzeyi",
    ["Adjust GLU's built-in effects. Custom files and theme sounds use their own volume."] = "GLU'nun yerleşik efektlerinin ses düzeyini ayarlar. Özel dosyalar ve tema sesleri kendi ses düzeylerini kullanır.",
    ["Adjust GLU's built-in ability reveal sounds. Custom files and theme sounds use their own volume."] = "GLU'nun yerleşik yetenek açılma seslerinin düzeyini ayarlar. Özel dosyalar ve tema sesleri kendi ses düzeylerini kullanır.",
} end)

RegisterLocaleBuilder("trTR", function() return {
    ["Gentler effects"] = "Daha yumuşak efektler",
    ["Screenshot personal bests"] = "Kişisel rekorların ekran görüntüsünü al",
    ["Screenshot guild records"] = "Lonca rekorlarının ekran görüntüsünü al",
    ["Soften bright flashes and reduce sparkles while keeping movement and ability reveals. Your individual effect settings are preserved."] = "Hareketi ve yetenek açılmalarını korurken parlak ışıkları yumuşatır ve parıltıları azaltır. Ayrı efekt ayarlarınız korunur.",
    ["Capture a screenshot when you beat a personal level time or full-run record. Previews and replays are excluded."] = "Bir seviye veya tüm ilerleyiş için kişisel zaman rekorunuzu kırdığınızda ekran görüntüsü alır. Önizlemeler ve tekrarlar hariçtir.",
    ["Capture a screenshot when you set a guild level time or full-run record. Previews and replays are excluded."] = "Bir seviye veya tüm ilerleyiş için lonca zaman rekoru kırdığınızda ekran görüntüsü alır. Önizlemeler ve tekrarlar hariçtir.",
} end)

RegisterLocaleBuilder("trTR", function() return {
    ["  /glu test [level] - preview a level-up, with milestone or max-level effects when applicable"] = "  /glu test [level] - uygun olduğunda dönüm noktası veya en yüksek seviye efektleriyle seviye atlamayı önizle",
    ["  /glu test count <1-30> - preview a chosen number of sample abilities"] = "  /glu test count <1-30> - seçilen sayıda örnek yeteneği önizle",
    ["  /glu test <max level> <personal|guild|both> [level|all] - preview full-run/final-level records (debug mode)"] = "  /glu test <max level> <personal|guild|both> [level|all] - tüm ilerleyiş ve son seviye rekorlarını önizle (hata ayıklama modu)",
    ["  /glu testlevels <from> <to> [1-30] - preview combined level gains (debug mode)"] = "  /glu testlevels <from> <to> [1-30] - birlikte kazanılan birden fazla seviyeyi önizle (hata ayıklama modu)",
    ["  /glu options       - open the settings page (also under Options > AddOns)"] = "  /glu options       - ayarlar sayfasını aç (Seçenekler > AddOns altında da bulunur)",
    ["  /glu sound         - toggle the level-up sound"] = "  /glu sound         - seviye atlama sesini aç veya kapat",
    ["  /glu duration N    - set how long the screen stays up (seconds)"] = "  /glu duration N    - pencerenin kaç saniye gösterileceğini ayarla",
    ["  /glu mode <x>      - use retail/forever training data, or auto-detect"] = "  /glu mode <x>      - Retail/Forever eğitmen verilerini veya otomatik algılamayı kullan",
    ["  /glu scan          - toggle auto-saving trainer data when you visit a trainer"] = "  /glu scan          - eğitmen ziyaretlerinde verileri otomatik kaydetmeyi aç veya kapat",
    ["  /glu scanprof      - toggle including profession trainers in that scan"] = "  /glu scanprof      - bu taramaya meslek eğitmenlerini dahil et veya hariç tut",
    ["  /glu trainerreport - export observed trainer catalogue changes"] = "  /glu trainerreport - gözlemlenen eğitmen kataloğu değişikliklerini dışa aktar",
    ["  /glu trainerreport clear - clear saved change reports"] = "  /glu trainerreport clear - kaydedilmiş değişiklik raporlarını temizle",
    ["  /glu cleartraining - wipe all scanned trainer data (fixes old bad/duplicate entries)"] = "  /glu cleartraining - yanlış veya yinelenen kayıtlar dahil taranmış tüm eğitmen verilerini sil",
    ["  /glu debug [on|off] - enable or disable debug commands (off by default)"] = "  /glu debug [on|off] - hata ayıklama komutlarını aç veya kapat (varsayılan olarak kapalıdır)",
    ["  /glu dumptraining - print cached skills and learned status"] = "  /glu dumptraining - önbellekteki yetenekleri ve öğrenilme durumlarını yazdır",
    ["  /glu dumpskills    - print Skills-tab, equipped, and trainable weapon data"] = "  /glu dumpskills    - Beceriler sekmesi, kuşanılan ve öğrenilebilir silah verilerini yazdır",
    ["  /glu testtrainer   - print the current unlearned skill list"] = "  /glu testtrainer   - mevcut öğrenilmemiş yetenek listesini yazdır",
    ["  /glu debugtime <new|slower|best|guild> - preview personal or guild time records (debug mode)"] = "  /glu debugtime <new|slower|best|guild> - kişisel veya lonca süre rekorlarını önizle (hata ayıklama modu)",
    ["  /glu debugportrait <info|delay|fail|unmasked|cat|bear|moonkin|travel|aquatic|tree> [nightelf|skyborne|tauren] - test 3D portraits and Druid forms (debug mode)"] = "  /glu debugportrait <info|delay|fail|unmasked|cat|bear|moonkin|travel|aquatic|tree> [nightelf|skyborne|tauren] - 3B portreleri ve Druid biçimlerini test et (hata ayıklama modu)",
    ["  /glu debugstats <old> <new> | reset - exact Strength totals, randomized remaining stats (debug mode)"] = "  /glu debugstats <old> <new> | reset - kesin Güç toplamlarını ve rastgele diğer istatistikleri göster (hata ayıklama modu)",
    ["  /glu debugmilestone <1-1000> | reset - save a custom milestone interval (active in debug mode)"] = "  /glu debugmilestone <1-1000> | reset - hata ayıklama modunda etkin olan özel dönüm noktası aralığını kaydet",
    ["  /glu debugweather <0-4> <0-1> - preview rain (1), snow (2), sandstorm (3), or no effect (0 and 4) in debug mode"] = "  /glu debugweather <0-4> <0-1> - hata ayıklama modunda yağmur (1), kar (2), kum fırtınası (3) veya efektsiz görünümü (0 ve 4) önizle",
    ["  /glu resettimers - clear this character's recorded level timers and best times"] = "  /glu resettimers - bu karakterin kaydedilmiş seviye sürelerini ve kişisel rekorlarını temizle",
    ["  /glu memory        - print current addon memory usage"] = "  /glu memory        - eklentinin mevcut bellek kullanımını yazdır",
    ["  /glu debugreport   - open a copyable report of recent addon errors"] = "  /glu debugreport   - son eklenti hatalarının kopyalanabilir raporunu aç",
    ["  /glu perf reset    - clear performance counters"] = "  /glu perf reset    - performans sayaçlarını sıfırla",
    ["  /glu combat        - toggle waiting for combat to end before showing"] = "  /glu combat        - göstermeden önce savaşın bitmesini beklemeyi aç veya kapat",
    ["Duration set to %ds."] = "Süre %ds olarak ayarlandı.",
    ["Current duration is %ds. Use /glu duration <seconds>."] = "Mevcut süre %ds. /glu duration <seconds> komutunu kullanın.",
    ["Mode set to %s (currently resolves to \"%s\")."] = "Mod %s olarak ayarlandı (şu anda algılanan: \"%s\").",
    ["Current mode is \"%s\" (resolves to \"%s\"). Use /glu mode <retail|forever|auto>."] = "Mevcut mod \"%s\" (algılanan: \"%s\"). /glu mode <retail|forever|auto> komutunu kullanın.",
    ["Cleared all scanned trainer data. Visit a trainer again to re-scan it."] = "Taranmış tüm eğitmen verileri temizlendi. Yeniden taramak için bir eğitmeni ziyaret edin.",
    ["Commands:"] = "Komutlar:",
} end)

RegisterLocaleBuilder("trTR", function() return {
} end)

RegisterLocaleBuilder("trTR", function() return {
    ["Adjust GLU's built-in effects. The slider previews a GLU sound. Custom files and theme sounds use their own volume."] = "GLU'nun yerleşik efektlerinin ses düzeyini ayarlar. Özel dosyalar ve tema sesleri kendi ses düzeylerini kullanır. Kaydırıcı önizleme için bir GLU sesi çalar.",
    ["Adjust GLU's built-in ability reveal sounds. The slider previews a GLU sound. Custom files and theme sounds use their own volume."] = "GLU'nun yerleşik yetenek açılma seslerinin düzeyini ayarlar. Özel dosyalar ve tema sesleri kendi ses düzeylerini kullanır. Kaydırıcı önizleme için bir GLU sesi çalar.",
} end)

RegisterLocaleBuilder("trTR", function() return {
    ["Enable \"%s\" to use this option."] = "Bu seçeneği kullanmak için \"%s\" seçeneğini açın.",
    ["Disable \"%s\" to use this option."] = "Bu seçeneği kullanmak için \"%s\" seçeneğini kapatın.",
    ["This option is only available to Hunters."] = "Bu seçenek yalnızca Avcılar tarafından kullanılabilir.",
    ["This option is only available to Warlocks."] = "Bu seçenek yalnızca Büyücüler (Warlock) tarafından kullanılabilir.",
    ["This option is only available to Druids."] = "Bu seçenek yalnızca Druidler tarafından kullanılabilir.",
    ["Trainer options are only available in WoW: Forever."] = "Eğitmen seçenekleri yalnızca WoW: Forever içinde kullanılabilir.",
    ["Select a textured theme to use this option."] = "Bu seçeneği kullanmak için dokulu bir tema seçin.",
    ["Select a custom theme pack to use its sounds."] = "Temanın seslerini kullanmak için özel bir tema paketi seçin.",
    ["Select a portrait ring to change its hue."] = "Tonunu değiştirmek için bir portre halkası seçin.",
    ["Select \"No portrait ring\" to change the portrait border colour."] = "Portre kenarlığı rengini değiştirmek için \"Portre halkası yok\" seçeneğini seçin.",
    ["This client does not provide weather information."] = "Bu istemci hava durumu bilgisi sağlamıyor.",
    ["Bundled trainer data is already available. Enable debug mode to capture trainer data."] = "Eğitmen verileri zaten eklentiye dahildir. Eğitmen verilerini kaydetmek için hata ayıklama modunu açın.",
    ["Choose a replacement level-up sound to use this option."] = "Bu seçeneği kullanmak için varsayılanın yerine başka bir seviye atlama sesi seçin.",
    ["This client does not support separate sound volume controls."] = "Bu istemci sesler için ayrı ses düzeyi denetimlerini desteklemiyor.",
    ["The selected sound uses game or theme volume and cannot be adjusted here."] = "Seçilen ses, oyunun veya temanın ses düzeyini kullanır ve buradan ayarlanamaz.",
    ["Select a profile other than Default to rename or delete it."] = "Yeniden adlandırmak veya silmek için varsayılan dışında bir profil seçin.",
    ["Select a character with recorded level times first."] = "Önce seviye süreleri kaydedilmiş bir karakter seçin.",
    ["Select Player 3D portrait to use this option."] = "Bu seçeneği kullanmak için Oyuncu 3B portresi seçin.",
} end)

RegisterLocaleBuilder("trTR", function() return {
    ["Enabling this turns off \"%s\"."] = "Bu seçeneği açmak \"%s\" seçeneğini kapatır.",
    ["Enabling this turns off \"%s\" and \"%s\"."] = "Bu seçeneği açmak \"%s\" ve \"%s\" seçeneklerini kapatır.",
} end)

RegisterLocaleBuilder("trTR", function() return {
    ["Ability filter"] = "Yetenek filtresi",
    ["No filter"] = "Filtre yok",
    ["This level only"] = "Yalnızca bu seviye",
    ["Latest rank only"] = "Yalnızca en yüksek kademe",
    ["Choose one filter for the abilities shown in the popup."] = "Açılır pencerede gösterilen yetenekler için bir filtre seçin.",
    ["Show all available abilities without a level or rank filter."] = "Seviye veya kademe filtresi olmadan kullanılabilir tüm yetenekleri gösterir.",
    ["Temporarily disabled by \"%s\". Your saved setting returns when it is turned off."] = "\"%s\" tarafından geçici olarak devre dışı bırakıldı. Bu seçenek kapatıldığında kayıtlı ayarınız geri gelir.",
    ["Using a 2D portrait while in Druid form. Your 3D portrait selection and adjustments are kept."] = "Druid biçimindeyken 2B portre kullanılır. 3B portre seçiminiz ve ayarlarınız korunur.",
    ["%s (temporarily overridden)"] = "%s (geçici olarak geçersiz kılındı)",
} end)

RegisterLocaleBuilder("trTR", function() return {
    ["Adjust supported GLU and theme effects. Previews use the active sound source; audio files use game volume."] = "Desteklenen GLU ve tema efektlerinin ses düzeyini ayarlar. Önizleme etkin ses kaynağını kullanır; ses dosyaları oyun ses düzeyini kullanır.",
    ["Adjust supported GLU and theme ability reveal sounds. Previews use the active sound source; audio files use game volume."] = "Desteklenen GLU ve tema yetenek açılış seslerinin düzeyini ayarlar. Önizleme etkin ses kaynağını kullanır; ses dosyaları oyun ses düzeyini kullanır.",
    ["The selected sounds are audio files and use the game's volume settings."] = "Seçilen sesler ses dosyalarıdır ve oyunun ses düzeyi ayarlarını kullanır.",
    ["Enable \"Use GLU Sounds\" or \"Use Theme Sounds\" to use this option."] = "Bu seçeneği kullanmak için \"GLU Seslerini Kullan\" veya \"Tema Seslerini Kullan\" seçeneğini açın.",
    ["No sounds are enabled for this group."] = "Bu grup için etkinleştirilmiş ses yok.",
    ["Only some selected sounds support volume adjustment. Audio files keep using game volume."] = "Seçilen seslerin yalnızca bazıları ses düzeyi ayarını destekler. Ses dosyaları oyun ses düzeyini kullanmaya devam eder.",
} end)

RegisterLocaleBuilder("trTR", function() return {
    ["Right-click to reveal all remaining abilities."] = "Kalan tüm yetenekleri açığa çıkarmak için sağ tıklayın.",
    ["%s: Reveal this ability"] = "%s: Bu yeteneği açığa çıkar",
    ["%s: Reveal all abilities"] = "%s: Tüm yetenekleri açığa çıkar",
} end)

RegisterLocaleBuilder("trTR", function() return {
    ["Sound name"] = "Ses adı",
    ["Add"] = "Ekle",
    ["Enter a name for this sound, then press +."] = "Bu ses için bir ad gir, ardından +'ya bas.",
    ["Save this sound in the Sound dropdown for all characters. Reuse a name to update its sound."] = "Bu sesi tüm karakterler için Ses listesine kaydet. Aynı adı kullanarak sesini güncelleyebilirsin.",
    ["Enter a sound name and a valid audio path, SoundKit ID or FileDataID first."] = "Önce bir ses adı ve geçerli bir ses yolu, SoundKit ID veya FileDataID gir.",
} end)

RegisterLocaleBuilder("trTR", function() return {
    ["Remove saved sound"] = "Kaydedilen sesi kaldır",
    ["Remove the selected user-added sound from the dropdown. The audio file is kept."] = "Seçili, kullanıcı tarafından eklenen sesi listeden kaldırır. Ses dosyası korunur.",
    ["Select a user-added sound to remove it from the list."] = "Listeden kaldırmak için kullanıcı tarafından eklenmiş bir ses seç.",
    ["You %s restart World of Warcraft once your sounds have been registered."] = "Seslerin kaydedildikten sonra World of Warcraft'ı %s yeniden başlatmalısın.",
} end)

RegisterLocaleBuilder("trTR", function() return {
    ["You can also use %s or %s, for example %s or %s, this does not require a restart."] = "%s veya %s de kullanabilirsin, örneğin %s veya %s. Bunun için yeniden başlatmak gerekmez.",
    ["must"] = "mutlaka",
} end)
