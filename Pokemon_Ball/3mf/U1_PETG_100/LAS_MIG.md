# Pokémon Ball • utskriftsguide för Snapmaker U1

100 mm, PETG, fyra 0,4 mm-munstycken. Öppna 3MF som projekt i Snapmaker Orca och kontrollera att färger och filament stämmer med dina rullar. Slica om efter ändringar. Behåll de variabla lagren i Light och Fine. Geometrin har kontrollerats digitalt. Insidans ytfinish, livslängden och låsens hållkraft behöver bekräftas på skrivaren.

## Välj projekt

Öppna [Print Plate](../Print_Plate/README.md) och välj motiv. Varje projekt omfattar båda skalen, båda ringarna och övrig mekanik. Normal ger 0,20 mm diameterspel. Behåll den stora öppningen nedåt och stöd avstängt för skalen. Kontrollera övergången till den plana ytan och bryggan i mitten. Vid trådig insida kan du jämföra Classic med Fine eller Standard.

| Skalprofil | Lager nära toppen | Förskjutning per lager nära toppen vid 100 mm | Skalsats med två färger |
|---|---|---|---|
| Original sphere | 0,20 mm | 1,48 mm | 82,84 g |
| Light | 0,08 mm | 0,20 mm | 90,79 g |
| Fine | 0,10 mm | 0,21 mm | 94,89 g |
| Standard | 0,20 mm | 0,31 mm | 102,77 g |

Värdena kommer från Snapmaker Orcas G-kod för Classic utan stöd. Förskjutningen avser största uppmätta radiella steg mellan innersta väggbanorna vid Z 25–44,1 mm. Det är ett jämförelsemått för väggstöd och säger inget säkert om den fysiska finishen. De nya profilerna avslutas med en nominellt 10 mm bred brygga.

Vid egen export genom Brepia måste lagren ställas in i slicern. SCAD styr geometrin. 100 mm Light använder 0,20 mm till Z 24, 0,12 mm vid Z 29 och 0,08 mm från Z 33 med mjuka övergångar. Fine går från 0,20 vid Z 24 till 0,10 vid Z 28. För andra diametrar läs startvärdet i OpenSCAD-konsolen och avsluta övergången före det värdet.

## Montering och provning

- De åtta mekanikdelarna omfattar två ringar, integrerad knapp med 0,10 mm projektion, låsbygel, gångjärnstapp, inåtriktad fjäder och två lösa fjäderaxlar. Montera knappen innan bygeln. För ned bygeln bakom båda tungorna med stödytorna mot knappen. Kontrollera att båda hakarna går i ingrepp. Centrera axlarna före skalen.
- Fjäderns axelavstånd är störst vid 74,21°. Mekaniskt stopp ligger vid 80°. Mät fri öppning, kvarstående vinkel och återgång med båda fjäderriktningarna och färdigt lock. Prova tio öppningar, därefter 100 cykler och 72 timmar i stängt läge. Kontrollera om bygeln flyttas, axlarna vandrar eller knappen kärvar.
- Vid ny export i OpenSCAD eller Brepia kompenserar `Auto Spring Strength` för både diameter och den extra belastningen med Dome eller Dome Light. Välj samma diameter och skalprofil vid export av `Lid spring`. Uppskattningen gäller Classic i PETG med fyra väggar och 20 % fyllning. Fjäderbladet begränsas till 1,60 mm. Sparade 3MF-filer uppdateras inte automatiskt.
- Light och övriga tidigare profiler behåller kalibreringen för det ursprungliga skalet. För 100 mm Light ökade det beräknade momentet vid stängt lock med 8,2 % i en modell med jämn densitet. Faktisk massa beror på väggar och fyllning. Ändra inte fjädertjockleken på måfå. Om det tyngre locket inte når önskad vinkel, prova små steg med Spring strength och kontrollera att haken går att frigöra.

## Modellval och samlingar

- Den ursprungliga geometrin ligger kvar som standard. Använd förinställning 12 till 15 för Light och 01 till 11 för övriga prov och vyer. Välj en enskild boll innan du exporterar. Gallery row ger två kolumner för mindre skärmar.
- Flat behåller originalmönstret. Subtle och Sculpted ändrar Great, Master, Quick, Timer och Net med upp till 0,4 respektive 0,8 mm relief. Välj OFF och Brepia Color för ny färgexport. STL saknar färger.
- Använd Collection preview med Orbit eller Vinge. Välj ett ställ i taget för utskrift. Ställen ligger i 07_Stall. Skriv ut en Orbit tile per boll och två Tile keys per skarv. Pressa ned nycklarna uppifrån. Justera Tile gap vid behov. Collection name ersätter bollnamnet. Nameplate ger en fristående skylt.
- Wall spacing guide markerar två Vinge-ställ med 112 mm centrumavstånd vid 100 mm diameter. Varje hålpar har 34 mm delning. Kontrollmät först. Välj infästning efter väggen och belastningen. Lyft av bollen före öppning på kompakt Vinge.
- Redigera gemensam geometri i pokemon_ball.scad och kör python3 sync_stands.py efteråt. Båda SCAD-filerna fungerar var för sig. De nya utskriftslägena för samlingen finns i huvudfilen.

## Teknisk kontroll • 23 december 2026

Utgångspunkt 4507c8be22ca7e55d2629a811c5665b132290cb6. OpenSCAD Nightly med Manifold, lokala Brepia Color/Parts och Snapmaker Orca 2.4.1. Slicerresultat.csv gäller enbart ställ och tillhörande delar. Alla mått i guiden avser nominella mått.

- De nya innerprofilerna kontrollerades vid 60, 77,78, 100 och 140 mm. Samma yttre sfär och samma geometri vid skalfästena som originalet, jämfört före valbar relief.
- Prov med den mest materialkrävande insidan och båda låsta fjäderriktningarna gav tomma skärningar mellan fjäder och skal vid 0°, 20°, 40°, 60°, 70°, 74,21° och 80° för samtliga fyra diametrar. Detta är diskreta geometrikontroller. De ger ingen garanti för hela rörelsen, passning, friktion eller utmattning.
- Den nya mekanikplattan testades med tre knappstilar och båda låsen. Hela översiktsläget finns kvar för separat placering i slicern. De färdiga projekten är bara avsedda för 100 mm.
- Samtliga 26 Light-projekt har originalmönster. Välj Relief i Print Plate/Original för de fem alternativen med högre mönster. Färgbyten kan öka kraftigt när lagerhöjden sänks. Vid egen utskrift med två enfärgade skal är separata jobb effektivare.
- Ställen och väggmallen är geometriskt kontrollerade. Vägginfästning, skruvval och lastkapacitet måste bedömas separat.
