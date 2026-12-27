# Message Signs

En fristående skrivbordsskylt med utbytbara budskap. Skriv ut ramen en gång och byt mellan hela skyltar och separata textrader. Insatsen är 116 × 54 × 2,0 mm med 0,6 mm upphöjd text som standard. Foten rymmer fem extra skyltar.

## Kom igång

Öppna [message_signs.scad](message_signs.scad) med [message_signs.json](message_signs.json) i samma mapp. Välj ett förval i Brepia eller OpenSCAD. Exemplen använder Liberation Sans Bold.

| Förval | Innehåll |
| --- | --- |
| 01–02 | Helt budskap, monterad skylt eller utskriftsplatta |
| 03–04 | Lösa rader, monterad skylt eller utskriftsplatta |
| 05–06 | Sex hela budskap eller tolv lösa rader |
| 07 | Egen text |
| 08 | Öppen fot med förvaring |

### Eget budskap

1. Sätt `message_choice` till `custom`. Ange till exempel `DU ÄR|GRYM!` i `custom_message`.
2. Låt `message_lines` stå på Auto för att använda dina radbrytningar med `|`. Utan avskiljare balanseras orden automatiskt. Ett valt antal rader fördelar om orden. Använd korta budskap för bästa läsbarhet.
3. Välj `message_format = whole` för en enda skylt eller `rows` för lösa rader. Exportera med `sign_view = insert`.
4. Vill du byta en enda rad i ett befintligt tvåradersset väljer du `single_row` och anger `message_lines = 2` samt bara den nya texten i `custom_message`. För tre rader väljer du 3. Ur en hel mening kan du i stället välja `row_number`, räknat uppifrån.

## Skriv ut och montera

[Färdiga 3MF-plattor](3mf/Print_Plate) för Snapmaker U1 använder PETG, 0,4 mm munstycke och 0,20 mm lager. Behåll riktningen och lämna stöd avstängt. `desk_whole_print_plate` och `desk_rows_print_plate` innehåller kompletta skyltpaket. Välj `refills` för extra budskap. De sex engelska budskapen inkluderar ”You can do it!”. Svenska ”Du klarar det!” kan väljas i generatorn.

- Lägg ramen med framsidan upp och skriv ut insatsen med texten uppåt. Vid manuellt färgbyte byter du före första lagret över 2,0 mm på insatsen.
- Skjut in insatsen med texten framåt. Sätt i den nedersta raden först. Dra insatsen uppåt med hjälp av urtaget. För vid behov den lilla fjädrande fliken på baksidan försiktigt bakåt. Med `card_catch = false` får du en ram utan spärr. `slide_gap` börjar på 0,25 mm per sida. Öka i steg om 0,05 mm om passningen går trögt.
- Tryck ned de två tapparna i skrivbordslocket. Lyft locket med ramen när du vill ta fram nya budskap. Välj 3–8 reservplatser med `storage_count`. Använd samma `desk_width` för fot, lock, ram och budskap.

Använd samma antal rader och samma bredd när du kombinerar textrader från olika budskap.

Passningen är kontrollerad digitalt. Testa en insats i ramen innan du skriver ut hela uppsättningen.

Notydesign · CC BY-NC-SA 4.0 · https://creativecommons.org/licenses/by-nc-sa/4.0/
