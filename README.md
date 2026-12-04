# AP5PM - Reztaurace
Rezervační a restaurační aplikace, jejíž hlavní funkcí je umožnění nalezení
nových a neobjevených restaurací a specialit v okolí uživatele.

![App GIF_1](Reztaurace/assets/gifs/main_p1.gif)
![App GIF_2](Reztaurace/assets/gifs/main_p2.gif)
![App GIF_3](Reztaurace/assets/gifs/main_p3.gif)
![App GIF_4](Reztaurace/assets/gifs/main_p4.gif)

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

<img src="Reztaurace/assets/gifs/homepage.gif" alt="Homepage GIF" width="318" height="565">

2. **Mapa restaurací**, na které si uživatel může zobrazit všechny doposud
   přidané restaurace, jejich lokaci na mapě, informace a otevírací dobu. Zároveň
   je možné si zobrazit veškeré menu dané restaurace nebo případně na pobočku
   zavolat.

<img src="Reztaurace/assets/gifs/map.gif" alt="Map GIF" width="318" height="565">

3. **Menu** jídel slouží k zobrazení celkové otevírací doby pobočky, společně
   s jednotlivými položkami, které si můžete objednat. Jednotlivá jídla obsahují
   fotku jídla společně s názvem a popisem daného jídla.

<img src="Reztaurace/assets/gifs/menu.gif" alt="Menu GIF" width="318" height="565">

4. **Kalendář** sloužící pro vytvoření připomínky ohledně návštěvy vybrané
   restaurace. Zároveň je opět uživateli umožněno zavolat na danou pobočku a
   domluvit si objednávku osobně.

<img src="Reztaurace/assets/gifs/calendar.gif" alt="Calendar GIF" width="318" height="565">

5. **Nastavení** obsahuje dvě hlavní nastavitelné funkce: tmavý režim a jazyk.
   Aplikace v tuto chvíli podporuje dva jazyky: čeština a angličtina. Veškerá
   aplikace je těmto jazykům přizpůsobena.

<img src="Reztaurace/assets/gifs/settings.gif" alt="Settings GIF" width="318" height="565">

## Použité nástroje
Pro samotný projekt byl využit Flutter framework. Pro zprostředkování
nativních funkcí, jako je lokace a kalendář byly použity pluginy
***geolocator***, ***latlong2***, ***device_calendar_plus***
a ***table_calendar***. Pro uložení dat do zařízení byl použit plugin
***shared_preferences***. Pro volání byl použit plugin ***url_launcher*** a pro
vytvoření pohyblivého panelu byl použit plugin ***sliding_up_panel***.

## Postup pro sestavení aplikace ze zdrojového kódu
1. Nainstalujte si <a href="https://developer.android.com/studio">Android Studio</a>
2. V SDK Manageru nainstalujte ***Android SDK 37.0***
3. Dále nainstalujte následující SDK Tools:
- ***Android SDK Build Tools 37.0.0***
- ***NDK (Side By Side) 28.2.13676358***
- ***Android SDK Command-line Tools (latest)***
- ***CMake 3.22.1***
- ***Android Emulator***
- ***Android SDK Platform-Tools***
4. Více informací a případný troubleshooting naleznete <a href="https://docs.flutter.dev/platform-integration/android/setup">ZDE</a>
5. Vytvořte si nový Android emulator s ***API 37.0***
6. Nainstalujte si Flutter podle <a href="https://docs.flutter.dev/install/manual">manuálu</a>
7. Po úspěšné instalaci a kontrole Flutter instalace pomocí `flutter doctor` otevřete
projekt
8. Před spuštěním v Emulatoru je nutné pro Flutter verze ***>3.47.9*** kliknout na ***main*** v horní liště
=> ***Edit Configurations...*** a do ***Additional run args*** dodat následující parametr: 
`--android-skip-build-dependency-validation`
9. Pro spuštění aplikace v Emulatoru nejdříve zapněte emulator, následně na horní liště
vyberte "*název_emulatoru*(mobile)"

## Postup pro spuštění aplikace
1. Otevřete nastavení telefonu a vyhledejte "Instalovat neznámé aplikace"
2. Mezi aplikacemi najděte prohlížeč, ze kterého budete aplikaci stahovat (např. Chrome)
3. U tohoto prohlížeče vyberte možnost "Povolit"
4. Stáhněte si aplikaci .apk
5. V souborech ji najděte a klikněte na ni
6. Postupujte podle pokynů na obrazovce
7. Po úspěšné instalaci můžete aplikaci spustit z domovské stránky Vašeho telefonu

## Rozdělení práce
| Práce     | Tomáš                                                                    | Dorien                                                                                             |
|-----------|--------------------------------------------------------------------------|----------------------------------------------------------------------------------------------------|
| Obrazovky | Mapa, nastavení                                                          | Hlavní stránka, menu, kalendář                                                                     |
| Backend   | Barvy, jazyk, tmavý režim, některá data, mapa, README a oprávnění lokace | Veškerý kalendář, modely restaurace, logika stavů, menu a jejich data, ikona a oprávnění kalendáře |
| Frontend  | Viz. obrazovky                                                           | Viz. obrazovky                                                                                     |