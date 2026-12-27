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
| 20–23 Armar | Pac-Man med cylinderled, lösa armar och kilar |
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

STL behåller formen men saknar färger. För färgutskrift behöver du ett färgformat eller måla delarna i slicern. En export från modellen innehåller inga slicerinställningar. Kontrollera stöden för tillbehören och använd skalens variabla lagerhöjd vid toppen. Förberedda 3MF-projekt med utskriftsinställningar finns i mappen `3mf`. Filamentpinnarna klipps till vid montering.


## Välj armfäste

| Shoulder Joint | Skal och delar | Passning |
| --- | --- | --- |
| Fixed | Det befintliga formstyrda hålet passar. Skriv ut armpar och eventuellt två kilar. | Arm Gap är 0,06 mm per sida. |
| Snap pivot | Samma hål. Skriv ut två Pivot hubs och rörliga armar. Äldre rörliga armar kan återanvändas med de nya naven. | Arm Gap styr navet i skalet. Shoulder Gap styr armen på navet. |
| Cylinder | Skriv ut nytt underskal och nya armar med Cylinder valt. Överskal, ben och ringar kan återanvändas vid samma figur, profil och övriga inställningar. | Ø8,00 mm tapp i Ø8,24 mm hål. Cylinder Gap är 0,12 mm per sida. |

För Pac-Man visar förinställning 20 cylinderleden. 21 exporterar armarna till den leden. 22 ger två kilar och 23 ger fasta armar för det vanliga underskalet med Light. I andra figurer väljer du först figur och sedan Shoulder Joint och Display Mode. Använd samma Crown Profile på underskal och armar.

1. Montera före ringarna. Rensa hålet på 2,00 mm i tappen. Tryck armen mot skalet. På Snap pivot sätter du i navet först.
2. Välj **en** låsning per arm. För in en rak 12 mm bit 1,75 mm filament från insidan eller välj Arm Lock → Printed wedges och skriv ut kilarna med flatsidan nedåt. Arm wedges ger enbart kilarna. För in den smala änden från den sida där hålet ligger längst från skalväggen. Det breda greppet ska stanna på insidan. Tryck för hand och avbryt om det kärvar.
3. Prova att dra armen försiktigt utåt. Kontrollera att låsningen sitter kvar när du rör armen. Cylinder roterar runt en axel riktad mot bollens mitt. Arm Angle visar rörelsen i modellen. Vrid inte förbi ett mekaniskt hinder. Friktion och förmåga att hålla en pose måste provas i utskrift.
4. Om de fasta armarna är för trånga, öka Arm Gap till 0,08 eller 0,10 mm och skriv ut armarna igen. Vid glapp kan du prova 0,04 mm. Arm Pin Relief styr avståndet till innerväggen. Minska det om låsningen tillåter för stor rörelse i sidled. Ändra bara ett värde i taget. Cylinder Gap ändrar hålet i skalet.

De små kilarna är lösa delar. Se till att de sitter kvar i den färdiga figuren.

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
- `peg_gap` styr spelet per sida för ben och huvuddelar. Byter du `crown_profile` måste tillbehören följa samma profil eftersom låshålen utgår från den invändiga formen.
- `lid_open_angle` visar en vinkel mellan 0° och 80°. Fjädern håller inte locket i den visade vinkeln. Tryck in sidoknappen före öppning. `button_press` visar rörelsen i procent.
- `Auto Spring Strength` tar hänsyn till Dome och Dome Light samt valda huvuddelar. Grundvärdet är ett 100 mm Pac-Man-lock med övre ring. För huvuddelarna beräknas vikten och avståndet till gångjärnet i stängt läge utifrån U1, PETG, fyra väggar och 20 % fyllning. Stöd, armar, ben och svansar räknas bort.
- Låt `Head Accessory Grams` stå på 0 för automatisk uppskattning. Om du väger de lösa huvuddelarna anger du deras sammanlagda vikt i gram, utan skal, ring och stöd. Värdet ersätter uppskattningen. Med `Ears` avstängt räknas inga huvuddelar.
- Vid byte av figur, `Ears` eller skalprofil exporterar du `Lid spring` med samma val som på figuren. Börja med `Spring Strength` på 100 % och kontrollera att låset går att frigöra. Med automatiken avstängd motsvarar 100 % ett fjäderblad på 0,80 mm. Tjockleken begränsas till 0,60–1,60 mm. Sparade 3MF-filer behåller sin ursprungliga fjäder.
- `include_lid_spring` påverkar ringarna. När fjädern väljs bort ändras gångjärnsdelarna och det inbyggda öppningsstoppet utgår. Använd matchande ringar.

## Utskrift på U1 med PETG och 0,4 mm munstycke

Öppna [Print Plate](3mf/Print_Plate/README.md) och välj en komplett 3MF för din figur. Normal ger 0,20 mm diameterspel. I de färdiga projekten ryms skal, mekanik och tillbehör tillsammans på en U1-platta. Behåll placeringen. Färgpaletten är anpassad till fyra verktyg.

1. Börja med de gemensamma mekanikdelarna. Prova låset med `ring_pair`, `button`, `keeper` och `pin` utan monterad fjäder. För in knappens styrningar i undre ringen och montera säkringen på insidan. Tryck på knappen och prova gångjärnet för hand.
2. Prova därefter `lid_spring` och `spring_axles` i ringarnas bakre fästen. Stöd båda halvorna. Tvinga aldrig låset.
3. Kontrollera skalen på plattan i Snapmaker Orca. Behåll öppningarna nedåt och den variabla lagerhöjden ned till 0,08 mm vid toppen. Detta är Light-profilen. Kontrollera att stöden begränsas till tillbehören. Kontrollera färger och verktyg innan utskrift.
4. Skriv ut tillbehören med stöd där det behövs. Rensa fästhålen. För in armar och ben i undre skalet och öron eller huvudbonad i locket innan ringarna monteras. Säkra benen och huvuddelarna med 12 mm av 1,75 mm filament. Armarna låses med filament eller kil enligt anvisningen ovan. Kontrollera att pinnarna sitter kvar.
5. Rikta skalens sidoöppningar mot knappen, tryck på skalen och kontrollera att låset rör sig fritt. Håll i figuren under det första öppningsprovet.

### Valbar axelled

`shoulder_joint = fixed` ger den vanliga armen. Med `pivot` sitter en separat del i samma formstyrda hål. `arm_angle` styr den fasta armens utskriftsvinkel eller visar en tänkt position för den rörliga armen. Välj 17 för att se Sonic med vridbara armar. Exportera 18 och 19 för tappar respektive armar. Snap pivot använder samma skal som fasta armar.

Montera först axeltapparna i skalet och säkra dem med filamentpinnarna. Prova att trycka en arm rakt över den delade tappen. Rensa bort eventuella stöd först. Om det kärvar, avbryt och kontrollera måtten. `shoulder_gap` styr radialspel i armens hål, som standard 0,24 mm. Skriv ut armen på nytt om du ändrar detta. Friktion och snäppkraft är ännu inte provade. Armen kan behöva stöd för att hålla en vald vinkel.

## Vad som har kontrollerats

- Fast arm och cylinderled har kontrollerats med filament och kil på sex skalprofiler. Rörelsekontrollen för cylinderarmen omfattar fem lägen från −30° till +25° med handske, robotklo och tagghandske. Resultaten gäller nominell CAD-geometri. Provtryck krävs för att bedöma grepp och slitage.

- OpenSCAD och Manifold gav slutna volymer med rätt antal kroppar vid byggplattan för 102 nya standardexporter. Alla 46 förinställningar kompilerades. Gallerierna renderades från CAD-geometrin i Brepia WASM.
- Den tidigare kontrollen av sidolåset gäller samma mekanik. Nya tillbehör kontrollerades mot kroppen. Rörliga armar provades digitalt i fem lägen från −30° till +25° för Sonic, Tails, Knuckles och Metal Sonic. Det är ingen simulering av den elastiska deformationen vid montering.
- Med homogen densitet, tom figur och förlängda hälar beräknades tyngdpunkten vid 80° öppning ligga innanför stödytan hos de nya standardfigurerna. Detta garanterar inte balans under fjäderrörelse eller med annat infill eller innehåll.
- Ingen fysisk provutskrift har gjorts. Kontrollera ytfinish, mått, balans och hållbarhet innan du skriver ut en hel serie. Figuren har lösa smådelar och är avsedd som prototyp.
