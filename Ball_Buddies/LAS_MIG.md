# Ball Buddies • 33 figurer för Ø100 mm

Öppna `ball_buddies.scad` i OpenSCAD med `ball_buddies.json` i samma mapp. Filen innehåller hela modellen och fungerar även i Brepia utan externa CAD-bibliotek. Figurerna är fristående tolkningar för privat provutskrift. Pokémonbollens andra ringar och lås passar inte här.

## Hitta en figur

Öppna **Character → Display Mode** och välj till exempel **Gallery - Sonic**. Varje galleri har en egen rad i samma meny. **Gallery - current character** följer gruppen som den valda figuren tillhör. Du kan också välja en sparad förinställning, exempelvis **10 Galleri Sonic**.

Aktivera **Portrait Gallery** för två kolumner på en smal skärm. **Gallery Labels** visar eller döljer namnen. Galleriet är en förminskad översikt med enklare geometri. Välj **Assembled** och därefter **Character** för att se en figur med mekanik och tillbehör i full detalj. Välj respektive utskriftsdel när du ska exportera.

| Förinställningar | Galleri och figurer |
| --- | --- |
| 00–09 Original | Pac-Man, WALL-E, Among Us, Astrodroid och mus |
| 10–16 Sonic | Sonic, Tails, Knuckles, Amy Rose, Shadow och Metal Sonic |
| 17–19 Sonic | Förhandsvisning av rörlig arm, axeltappar och armar |
| 30–35 Arcade | Mario, Luigi, Kirby, Blinky och Boo |
| 40–46 Space | Darth Vader, Stormtrooper, Grogu, BB-8, EVE och Bender |
| 50–55 Animals | Katt, hund, panda, groda och kanin |
| 60–66 Legends | Cyklop, vampyr, drake, zombie, enhörning och viking |

## Print Plate • alla delar i utskriftsläge

Välj figur och tillbehör först. Byt sedan **Display Mode** i gruppen **Character**. En ny sparad förinställning kan ändra visningsläget igen.

| Val | Delar |
| --- | --- |
| Print Plate | Hela figuren med valda tillbehör och all tillhörande mekanik |
| Print Plate - Body | Båda skalen, munringarna, knappen, säkringen, gångjärnstappen och valda fjäderdelar |
| Print Plate - Accessories | Valda armar, ben, huvuddelar och axeltappar för rörliga armar. Kräver minst ett tillbehör |

Delarna ligger i full skala, med kontaktytan på z = 0. Den samlade layouten kan vara större än skrivarens byggyta. Behåll 100 % skala. Om slicern visar allt som ett objekt väljer du **Split to objects** (Dela upp i objekt) och fördelar dem över flera plattor. Använd samma inställningar för båda exporterna om du väljer de två mindre layouterna.

STL behåller formen men saknar färger. För färgutskrift behöver du ett färgformat eller måla delarna i slicern. En export från modellen innehåller inga slicerinställningar. Kontrollera stöden för tillbehören och använd skalens variabla lagerhöjd vid toppen. Förberedda 3MF-projekt med utskriftsinställningar finns i mappen `3mf`. Låspinnarna av 1,75 mm filament klipps till vid montering.


## Anpassa kroppen

- `arms`, `legs` och `ears` styr både delarna och deras fästhål. Avstängda delar kräver skal som är exporterade med samma inställningar.
- `ears` omfattar även taggar, horn och huvudbonader. I läget Auto får figuren sina egna delar. En mössa eller hjälm kan ha två fästen i ett enda stycke. En del öron och taggar har en liten plan kontaktyta i utskriftsläget.
- `arm_style` väljer handskar, robotklor eller handskar med taggar. `footwear` väljer skor, löparskor, band eller mjuka fötter. Händerna skrivs ut tillsammans med armarna och fötterna tillsammans med benen.
- Robotklon har ett fast, öppet grepp. Skriv ut den med den plana utsidan mot byggplattan. Den sexkantiga fördjupningen är en dekoration. Knuckles handske har två rundade taggar. Kontrollera stöden under taggarna i slicern.
- Båda handtyperna passar samma fästen som tidigare. Välj `Both arms` för ett nytt armpar. Vid byte till `Snap pivot` behövs även `Pivot hubs`.
- Välj `Shoulder section` och titta uppifrån för att granska högra axeln. Gult visar skalet, turkost visar det fasta navet och orange visar armen. Snittet är endast till för inspektion.
- `Hub Clearance` anger nominellt avstånd från navets välvda yta till skalet. Standard är 0,18 mm. Prova 0,35 mm om delarna ligger an efter utskrift. Skriv endast ut `Pivot hubs` igen. `Shoulder Gap` styr i stället spelet i den rörliga leden. `Peg Gap` styr hålet i skalet.
- `tails_style` aktiverar de dubbla svansarna som sitter på hälstöden. Ben krävs. Tails använder dem automatiskt.
- Behåll `long_heels` för öppet lock. Mario, Luigi och vikingen har extra långa hälar. Om du byter huvudbonad, exportera också benen på nytt för rätt hälslängd.
- `peg_gap` styr spelet per sida vid fästhålen. Byter du `crown_profile` måste tillbehören följa samma profil eftersom låshålen utgår från den invändiga formen.
- `lid_open_angle` visar en vinkel mellan 0° och 80°. Fjädern håller inte locket i den visade vinkeln. Tryck in sidoknappen före öppning. `button_press` visar rörelsen i procent.
- `Auto Spring Strength` tar hänsyn till Dome och Dome Light samt valda huvuddelar. Grundvärdet är ett 100 mm Pac-Man-lock med övre ring. För huvuddelarna beräknas vikten och avståndet till gångjärnet i stängt läge utifrån U1, PETG, fyra väggar och 20 % fyllning. Stöd, armar, ben och svansar räknas bort.
- Låt `Head Accessory Grams` stå på 0 för automatisk uppskattning. Om du väger de lösa huvuddelarna anger du deras sammanlagda vikt i gram, utan skal, ring och stöd. Värdet ersätter uppskattningen. Med `Ears` avstängt räknas inga huvuddelar.
- Vid byte av figur, `Ears` eller skalprofil exporterar du `Lid spring` med samma val som på figuren. Börja med `Spring Strength` på 100 % och kontrollera att låset går att frigöra. Med automatiken avstängd motsvarar 100 % ett fjäderblad på 0,80 mm. Tjockleken begränsas till 0,60–1,60 mm. Sparade 3MF-filer behåller sin ursprungliga fjäder.
- `include_lid_spring` påverkar ringarna. När fjädern väljs bort ändras gångjärnsdelarna och det inbyggda öppningsstoppet utgår. Använd matchande ringar.

## Utskrift på U1 med PETG och 0,4 mm munstycke

Färdiga projekt finns för Pac-Man och Sonic-gruppen. Övriga figurer exporteras del för del i OpenSCAD. Färgantalet i övriga figurer kan kräva att du slår ihop färger i slicern. Ansiktena består av upphöjda ytor och fungerar även vid enfärgsutskrift.

1. Börja med de gemensamma mekanikdelarna. Prova låset med `ring_pair`, `button`, `keeper` och `pin` utan monterad fjäder. För in knappens styrningar i undre ringen och montera säkringen på insidan. Tryck på knappen och prova gångjärnet för hand.
2. Prova därefter `lid_spring` och `spring_axles` i ringarnas bakre fästen. Stöd båda halvorna. Tvinga aldrig låset.
3. Öppna vald figurs `shell_pair` i Snapmaker Orca. Behåll öppningarna nedåt och den variabla lagerhöjden ned till 0,08 mm vid toppen. Detta är Light-profilen. Skalen är slicade utan stöd. Kontrollera färger och verktyg innan utskrift.
4. Skriv ut tillbehören med stöd där det behövs. Rensa fästhålen. För in armar och ben i undre skalet och öron eller huvudbonad i locket innan ringarna monteras. För varje fäste används en 12 mm lång rak bit av 1,75 mm filament genom det lutande hålet från insidan. Kontrollera att pinnarna sitter kvar.
5. Rikta skalens sidoöppningar mot knappen, tryck på skalen och kontrollera att låset rör sig fritt. Håll i figuren under det första öppningsprovet.

### Sonic-gruppen

I `3mf/Sonic_U1_PETG` väljer du mekaniken ur `Gemensamt` och resten ur en figurmapp. Färger kan behöva laddas om mellan projekten. Använd vanliga armar eller byt ut dem mot delarna för den valbara axelleden. Välj endast ett skalpar. För Sonics enfärgade prov är slicerns uppskattning 80,11 g och 4 h 16 min. Fyrfärgsversionen ligger på 97,97 g och 6 h 22 min. Dessa siffror avser enbart skalparet.

För fyra verktyg har jag slagit ihop några färger i tre skalprojekt. Amy får en ljusare nos, Shadow använder en gemensam mörk nyans och Metal Sonic får silvergrå ögonblänk. Originalpaletterna finns i OpenSCAD.

### Valbar axelled

`shoulder_joint = fixed` ger den vanliga armen. Med `pivot` sitter en separat del i samma formstyrda hål. `arm_angle` styr den fasta armens utskriftsvinkel eller visar en tänkt position för den rörliga armen. Välj 17 för att se Sonic med vridbara armar. Exportera 18 och 19 för tappar respektive armar. Skalen är samma som för fasta armar.

Montera först axeltapparna i skalet och säkra dem med filamentpinnarna. Prova att trycka en arm rakt över den delade tappen. Rensa bort eventuella stöd först. Om det kärvar, avbryt och kontrollera måtten. `shoulder_gap` styr radialspel i armens hål, som standard 0,24 mm. Skriv ut armen på nytt om du ändrar detta. Friktion och snäppkraft är ännu inte provade. Armen kan behöva stöd för att hålla en vald vinkel.

## Vad som har kontrollerats

- OpenSCAD och Manifold gav slutna volymer med rätt antal kroppar vid byggplattan för 102 nya standardexporter. Alla 46 förinställningar kompilerades. Gallerierna renderades från CAD-geometrin i Brepia WASM.
- Den tidigare kontrollen av sidolåset gäller samma mekanik. Nya tillbehör kontrollerades mot kroppen. Rörliga armar provades digitalt i fem lägen från −30° till +25° för Sonic, Tails, Knuckles och Metal Sonic. Det är ingen simulering av den elastiska deformationen vid montering.
- Med homogen densitet, tom figur och förlängda hälar beräknades tyngdpunkten vid 80° öppning ligga innanför stödytan hos de nya standardfigurerna. Detta garanterar inte balans under fjäderrörelse eller med annat infill eller innehåll.
- Ingen fysisk provutskrift har gjorts. Kontrollera ytfinish, mått, balans och hållbarhet innan du skriver ut en hel serie. Figuren har lösa smådelar och är avsedd som prototyp.

