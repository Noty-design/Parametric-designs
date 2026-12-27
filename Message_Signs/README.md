# Message Signs

En ram tar antingen en hel budskapsskylt eller en uppsättning lösa rader. Båda matas in uppifrån. Hela skyltar är standard.

| Modell | Insats i mm | Förvaring med standardmåtten |
| --- | --- | --- |
| Desk | 116 × 54 × 2,0 | Fem extra skyltar under locket i foten |
| Buddy | 50 × 24 × 1,6 | Fem extra skyltar i en lös ask i den öppningsbara bollen |

Bokstäverna bygger ytterligare 0,6 mm. Storlekarna har var sin ram. Rader från olika budskap går att kombinera inom samma storlek och med samma antal rader.

## Kom igång i OpenSCAD eller Brepia

Öppna `message_signs.scad` med `message_signs.json` i samma mapp. Båda storlekarna finns i den fristående filen. Inga externa SCAD-bibliotek behövs. Använd Liberation Sans Bold för samma textmått som i exemplen.

| Förval | Innehåll |
| --- | --- |
| 01–02 / 11–12 | Monterad skylt / utskriftsplatta med helt budskap |
| 03–04 / 13–14 | Monterad skylt / utskriftsplatta med separata rader |
| 05–06 / 15–16 | Sex extra budskap som skyltar / tolv lösa rader |
| 07 / 17 | Egen text |
| 08 / 18 | Öppen fot / fylld ask |

Det lägre numret gäller skrivbordsskylten och det högre gäller Ball Buddies. I `Ball_Buddies/ball_buddies.scad` finns dessutom förval 24–29 för att visa skylten på figuren, öppna munnen eller skriva ut tillbehör. De ursprungliga förvalen har skylten avstängd.

### Eget budskap

1. Välj `sign_model` och sätt `message_choice` till `custom`. Ange till exempel `DU ÄR|GRYM!` i `custom_message`.
2. Låt `message_lines` stå på Auto för att använda dina radbrytningar med `|`. Utan avskiljare balanseras orden automatiskt. Ett valt antal rader fördelar om orden. Använd korta budskap, särskilt i miniformatet.
3. Välj `message_format = whole` för en enda skylt eller `rows` för lösa rader. Exportera med `sign_view = insert`. I Ball Buddies heter läget `sign_insert`.
4. Vill du byta en enda rad i ett befintligt tvåradersset väljer du `single_row` och anger `message_lines = 2` samt bara den nya texten i `custom_message`. För tre rader väljer du 3. Ur en hel mening kan du i stället välja `row_number`, räknat uppifrån.

## Skriv ut och montera

U1-projekten i `3mf/Print_Plate` har 0,4 mm munstycke, 0,20 mm lager och PETG. Kontrollera färger och filament mot skrivaren. Behåll riktningen och lämna stöd avstängt. `whole_print_plate` och `rows_print_plate` är kompletta skyltpaket. `refills` innehåller bara extra budskap. De sex engelska budskapen inkluderar startsatsen ”You can do it!”. Svenska ”Du klarar det!” finns också som val i generatorn.

- Lägg ramen med framsidan upp och skriv ut insatsen med texten uppåt. Ändra färg efter 2,0 mm på Desk eller 1,6 mm på Buddy vid separat enfärgsutskrift med lagerbyte.
- Skjut in insatsen med texten framåt. Sätt i den nedersta raden först. Dra insatsen uppåt med hjälp av urtaget. För vid behov den lilla fjädrande fliken på baksidan försiktigt bakåt. Med `card_catch = false` får du en ram utan spärr. `slide_gap` börjar på 0,25 mm per sida. Öka i steg om 0,05 mm om passningen går trögt.
- Tryck ned de två tapparna i skrivbordslocket. Lyft locket med ramen när du vill ta fram nya budskap. Välj 3–8 reservplatser med `storage_count`. Använd samma `desk_width` för fot, lock, ram och budskap.
- Tillbehörspaketet för Ball Buddies passar den 100 mm stora kroppen med formade armhål. Välj `shoulder_joint = fixed` och aktivera armarna. Ett skal för Snap pivot har samma hål. Ta i så fall bort navet först. Den runda Cylinder-infästningen kräver en annan underdel. Färdiga plattor gäller Light. För Dome och Standard (coarse) väljer du rätt `crown_profile` och exporterar armarnas geometri på nytt.
- Montera hållararmarna från sidorna och lås dem inifrån med de två kilarna eller 12 mm långa bitar av 1,75 mm filament. Skjut ned ramens sidoflikar i händerna. Öppna munnen helt och sänk ned den lösa asken i underdelen. På Dome ska askens långsida peka framåt/bakåt. Förvara skyltarna liggande med texten uppåt. Ta ur asken innan figuren vänds upp och ned.

Passningen är kontrollerad digitalt. Testa en insats i ramen innan du skriver ut hela uppsättningen.

Notydesign · CC BY-NC-SA 4.0 · https://creativecommons.org/licenses/by-nc-sa/4.0/
