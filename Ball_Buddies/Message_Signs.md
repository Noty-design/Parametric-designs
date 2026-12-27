# Utbytbara skyltar till Ball Buddies

Öppna [ball_buddies.scad](ball_buddies.scad) med [ball_buddies.json](ball_buddies.json) i samma mapp. Välj ett förval i Brepia eller OpenSCAD. På en egen figur aktiverar du armarna och väljer `sign_enabled = true`. Insatserna är 50 × 24 × 1,6 mm plus 0,6 mm upphöjd text. Den lösa asken i bollen rymmer fem extraskyltar.

| Förval | Visning eller utskrift |
| --- | --- |
| 24 / 29 | Pac-Man eller Sonic med skylt |
| 25 / 26 | Tillbehörsplatta med hel skylt eller lösa rader |
| 27 / 84 | Öppen mun med förvaring eller enbart fylld ask |
| 28 / 82 | Sex hela budskap eller tolv lösa rader |
| 70–79 | Höjdinställning, höger och vänster grepp, robotklo och tagghandske |
| 80 / 81 | Skylt och armar utan figur med helt budskap eller lösa rader |
| 83 | Eget budskap |

### Eget budskap

1. Sätt `message_choice` till `custom`. Ange till exempel `DU ÄR|GRYM!` i `custom_message`.
2. Låt `message_lines` stå på Auto för att använda dina radbrytningar med `|`. Utan avskiljare balanseras orden automatiskt. Ett valt antal rader fördelar om orden. Använd korta budskap för bästa läsbarhet.
3. Välj `message_format = whole` för en enda skylt eller `rows` för lösa rader. Exportera med `display_mode = sign_insert`.
4. Vill du byta en enda rad i ett befintligt tvåradersset väljer du `sign_row` och anger `message_lines = 2` samt bara den nya texten i `custom_message`. För tre rader väljer du 3. Ur en hel mening kan du i stället välja `row_number`, räknat uppifrån.

## Skriv ut och montera

[Färdiga 3MF-plattor](3mf/Print_Plate/Message_Signs) för Snapmaker U1 använder PETG, 0,4 mm munstycke och 0,20 mm lager. `buddy_whole_print_plate` och `buddy_rows_print_plate` innehåller de ursprungliga fasta greppen. Välj `refills` för fler budskap. Vid manuellt färgbyte byter du före första lagret över 1,6 mm på insatsen.

- Skjut in insatsen med texten framåt. Sätt i den nedersta raden först. Dra insatsen uppåt med hjälp av urtaget. För vid behov den lilla fjädrande fliken på baksidan försiktigt bakåt. Med `card_catch = false` får du en ram utan spärr. `slide_gap` börjar på 0,25 mm per sida. Öka i steg om 0,05 mm om passningen går trögt.
- Det ursprungliga tvåhandspaketet för Ball Buddies passar den 100 mm stora kroppen med formade armhål. Välj `shoulder_joint = fixed` och aktivera armarna. Ett skal för Snap pivot har samma hål. Ta i så fall bort navet först. Den runda Cylinder-infästningen kräver en annan underdel. Färdiga plattor gäller Light. För Dome och Standard (coarse) väljer du rätt `crown_profile` och exporterar armarnas geometri på nytt.
- Montera hållararmarna från sidorna och lås dem inifrån med de två kilarna eller 12 mm långa bitar av 1,75 mm filament. Skjut ned ramens sidoflikar i händerna. Öppna munnen helt och sänk ned den lösa asken i underdelen. På Dome ska askens långsida peka framåt/bakåt. Förvara skyltarna liggande med texten uppåt. Ta ur asken innan figuren vänds upp och ned.

## Ball Buddies med höjbar skylt och enhandsgrepp

Använd samma budskapsinsatser på 50 × 24 mm som tidigare. Välj rätt `shoulder_joint` för hålen i den befintliga underdelen. Alla färdiga tillbehörsplattor gäller 100 mm och Light. Vid annan skalprofil ska `crown_profile` matcha skalet innan du exporterar. I Ball Buddies aktiveras skylten med `sign_enabled`.

| Förval | Visning eller utskrift |
| --- | --- |
| 70 / 71 / 72 | Två händer med Cylinder i högt, mellan- eller lågt läge |
| 73 | Samma utskriftsplatta för alla tre höjder |
| 74 / 75 | Höger handske med Cylinder, monterad / platta |
| 76 / 77 | Vänster handske med Fixed, monterad / platta |
| 78 | Robotklo med Cylinder |
| 79 | Tagghandske med Snap pivot |

### Två händer

Montera båda de nya armarna i de runda hålen och säkra dem från insidan med kilar eller filament. Välj `sign_grip = both`. Med `sign_height` kan du förhandsvisa de tre höjderna. På den utskrivna figuren lyfter du ramen ur greppen, vrider båda armarna lika mycket och sänker ned ramen igen. Passa in samma urtag på båda sidor över de små klackarna i händerna.

- Yttersta urtagen ger högsta läget.
- Mellersta urtagen ger mellanläget.
- Innersta urtagen ger lägsta läget.

Höjdskillnaden mellan ytterlägena är cirka 22 mm. Lyft ramen före justering så att klackarna går fria. Den gamla fasta tvåhandsramen har kortare sidoflikar och saknar urtag.

### En hand

Välj `sign_grip = left` eller `right` sett framifrån. Ställ in `arm_style` för vanlig handske, tagghandske eller robotklo. Välj Fixed, Cylinder eller Snap pivot. Vid Snap pivot återanvänds navet. En ny figur med Snap pivot behöver även nav från Ball Buddies. `arm_angle` styr vinkeln på armen. På Fixed bestäms vinkeln vid utskrift.

1. Skriv ut bara den valda armen och den matchande ramen om du redan har budskap och förvaring. Välj `sign_arms` och `sign_frame` i Ball Buddies. Plattan innehåller också budskap, förvaringsask och två kilar.
2. Behåll den andra armen. Den gamla handen utan hål behöver bytas på skyltsidan. Montera ersättningsarmen och för ned ramens tapp i det förstärkta hålet tills den breda ansatsen vilar mot handen.
3. Tappen är 5 × 4 mm och 16 mm lång. `stem_gap` börjar på 0,22 mm per sida. Ändra i steg om 0,05 mm vid behov och skriv ut handen igen. Tappen sitter förskjuten från mitten så att ramen går fri från skalet och knappen. Byter du sida behöver du motsvarande ram. Texten förblir rättvänd.
4. På Cylinder har enhandsarmen ett kort friktionsband. `sign_peg_trim` ökar radien lokalt med 0,10 mm som standard. Öka lite om armen sjunker och minska om den kärvar. Det påverkar bara den nya armen. Börja med små justeringar på 0,01–0,02 mm.

De nya greppens 3MF-filer finns i [Grips](3mf/Print_Plate/Message_Signs/Grips). Filnamnen anger hand, infästning och handtyp. Stöd från byggplattan är aktiverat för dessa projekt. Rensa bort eventuellt stöd kring cylindertappen och kontrollera tvärhålet innan montering. Passning och friktion behöver provas på den egna skrivaren.

Passningen är kontrollerad digitalt. Testa en insats i ramen innan du skriver ut hela uppsättningen.

Notydesign · CC BY-NC-SA 4.0 · https://creativecommons.org/licenses/by-nc-sa/4.0/
