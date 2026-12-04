# AP5PM - Reztaurace
Rezervační a restaurační aplikace, jejíž hlavní funkcí je umožnění nalezení
nových a neobjevených restaurací a specialit v okolí uživatele.

![App GIF](Reztaurace/assets/gifs/main.gif)

## Hlavní funkce
- Přehled lokací s jejich fotkami a názvy
- Náhodně vybrané jídla z restaurací pro rozšíření chuťových obzorů
- Mapa s jednotlivými restauracemi, kterou lze zobrazit i bez udělení oprávnění
  lokace
- Možnost zobrazení více informací o restauraci, jako je název, dnešní otevírací doba
  a popis samotné restaurace přímo po výběru na mapě
- Tlačítka pro zobrazení menu, případně zavolání na pobočku pro domluvu rezervace
- Seznam jednotlivých jídel a otevírací doby dané restaurace po jejím výběru na mapě
- Možnost přidat si připomínku o vytvoření rezervace do systémového kalendáře
- Interaktivní kalendář
- Možnost nastavení tmavého režimu a jazyka
- Světlý a tmavý režim obsahují charakteristické barvy pro dodání barevné estetiky
- Výběr mezi českým a anglickým jazykem
- Podpora offline režimu společně se zobrazením prozkoumaných částí mapy

## Obrazovky
1. **Domovská stránka** s přehledem restaurací, společně s
   náhodně vybranými jídly, které by mohly uživatele zaujmout. Kliknutí
   na jednotlivé ikony a fotky uživatele přesune na jednotlivé obrazovky
   obsahující více informací.

![Homepage GIF](Reztaurace/assets/gifs/homepage.gif)

2. **Mapa restaurací**, na které si uživatel může zobrazit všechny doposud
   přidané restaurace, jejich lokaci na mapě, informace a otevírací dobu. Zároveň
   je možné si zobrazit veškeré menu dané restaurace nebo případně na pobočku
   zavolat.

![Map GIF](Reztaurace/assets/gifs/map.gif)

3. **Menu** jídel slouží k zobrazení celkové otevírací doby pobočky, společně
   s jednotlivými položkami, které si můžete objednat. Jednotlivá jídla obsahují
   fotku jídla společně s názvem a popisem daného jídla.

![Menu GIF](Reztaurace/assets/gifs/menu.gif)

4. **Kalendář** sloužící pro vytvoření připomínky ohledně návštěvy vybrané
   restaurace. Zároveň je opět uživateli umožněno zavolat na danou pobočku a
   domluvit si objednávku osobně.

![Calendar GIF](Reztaurace/assets/gifs/calendar.gif)

5. **Nastavení** obsahuje dvě hlavní nastavitelné funkce: tmavý režim a jazyk.
   Aplikace v tuto chvíli podporuje dva jazyky: čeština a angličtina. Veškerá
   aplikace je těmto jazykům přizpůsobena.

![Settings GIF](Reztaurace/assets/gifs/settings.gif)

## Použité nástroje
Pro samotný projekt byl využit Flutter framework. Pro zprostředkování
nativních funkcí, jako je lokace a kalendář byly použity pluginy
***geolocator***, ***latlong2***, ***device_calendar_plus***
a ***table_calendar***. Pro uložení dat do zařízení byl použit plugin
***shared_preferences***. Pro volání byl použit plugin ***url_launcher*** a pro
vytvoření pohyblivého panelu byl použit plugin ***sliding_up_panel***.