# Bollgalleriet • Snapmaker U1 • PETG

Öppna **Galleri.html** lokalt och behåll mappen [Print Plate](../Print_Plate/README.md) bredvid gallerimappen. Välj mellan 60 motiv i slät yta eller struktur. Varje länk öppnar ett komplett projekt med två skal, ringar och mekanik. Normal ger 0,20 mm diameterspel. Tider, vikter och verktygsbyten i galleriet gäller tidigare mätningar av enbart skalen.

## Välj yta

Under Ball design i båda SCAD-filerna väljer du ett motiv i en av de sex nya serierna. Låt Show markings vara på. Välj Marking finish och ställ in ytan.

- Flat är den befintliga färgvarianten och är fortfarande förvald.
- Subtle ger upp till 0,40 mm upphöjning eller 0,30 mm försänkning. Exportera från SCAD om du vill använda den här nivån.
- Sculpted ger upp till 0,80 mm upphöjning eller 0,55 mm försänkning. Det är den här nivån som används i galleriets 3MF-projekt med struktur.
- Monochrome relief ger samma struktur med en gemensam färg på båda skalen. Välj Relief colour för visningen. Exportera Shell pair som STL för enfärg eller använd Brepia Color för färgad 3MF.

Detaljerna på undersidan är försänkta för att bollen ska ligga jämnt i stället. Golfbollen har skålformade gropar. Fotbollens fält och tennisbollens sömmar är nedsänkta. På många motiv bygger detaljerna på locket utåt, så den lokala ytterradien kan öka med upp till 0,8 mm. Det finns fria ytor vid knappen, gångjärnet och skarven. På lock under 80 mm utelämnas fyra regndroppar och en chokladbit på respektive modell för att hålla knappen och gångjärnet fria. Insidan är densamma som i motsvarande släta modell.

## Skriv ut

1. Välj motiv och yta. Hämta projektet med 0,20 mm Ring Fit i namnet.
2. Öppna filen som projekt i Snapmaker Orca. Kontrollera filament och färgordning mot dina rullar. Profilerna är avsedda för PETG och 0,4 mm munstycken. Behåll öppningarna mot plattan, stöd avstängt och den variabla lagerhöjden. Kontrollera att lagerhöjden sjunker till 0,08 mm före taket. Slica om före utskrift.
3. Insidan använder Light med en lutande övergång till en kort brygga på ca 10 mm. Kontrollera bryggan i lagerförhandsvisningen. Ytfinish, vidhäftning och passning behöver provas på skrivaren.

## Ändra modellen

I OpenSCAD eller Brepia väljer du Assembled och sedan Ball design → Ball series. Välj Gallery i seriens meny för att jämföra tio motiv eller välj motivets namn för att arbeta med en boll. Välj Front för läsbara etiketter. Portrait gallery visar två kolumner. Original 26 behåller radväljaren Gallery row. I ställfilen styr Show ball om bollen visas.

För egen export väljer du ett enskilt motiv, önskad diameter, Crown profile = Light och Shell pair. Vid ny export måste du själv ange den variabla lagerhöjden i slicern. Läs startvärdet i OpenSCAD-konsolen för den valda diametern. STL saknar färger. I läget Flat är färgfälten endast 0,025–0,050 mm djupa. Galleriet använder förenklad geometri.

## Digital kontroll

Alla 60 skalpar med Light har kontrollerats som två slutna kroppar vid 60, 77,78, 100 och 140 mm. De färgsatta projekten på 100 mm har slicats i Snapmaker Orca utan stöd. Tid, vikt och antal byten kommer från den körningen och kan ändras med andra inställningar. Ingen fysisk provutskrift ingår.

De sex serierna delar geometri med originalet. Ändra källan i pokemon_ball.scad och använd sync_stands.py för att återskapa den fristående ställfilen. Ställfilens förvalda knapp skiljer sig från huvudfilens. För en direkt jämförelse väljer du Integrated ring och 0,10 mm Button projection i huvudfilen.
