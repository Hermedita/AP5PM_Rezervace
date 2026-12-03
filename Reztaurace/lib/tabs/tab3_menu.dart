import 'package:flutter/material.dart';
import 'package:reztaurace/data/lang_data.dart';
import 'package:reztaurace/data/menuItem_data.dart';
import 'package:reztaurace/data/restaurant_data.dart';
import 'package:reztaurace/widgets/menu_list_item.dart';

import '../data/themes/colors.dart';
import '../models/menuItem.dart';
import '../models/openingDay_enum.dart';
import '../models/restaurant.dart';
import '../states/state_restaurant.dart';

import 'package:reztaurace/darkMode/setMode.dart';

class Menu extends StatefulWidget{
  const Menu({super.key});

  @override
  State<Menu> createState() => _MenuState();}

  class _MenuState extends State<Menu> {
    List<MenuItem> _menus = [];
    bool _loading_active = false;

  @override
  void initState() {
    super.initState();
    selectedRestaurant.addListener(_onRestaurantChanged);
    WidgetsBinding.instance.addPostFrameCallback((_) => _onRestaurantChanged());
  }

  @override
  void dispose() {
    selectedRestaurant.removeListener(_onRestaurantChanged);
    super.dispose();
  }

  Future<void> _onRestaurantChanged() async {
    final restaurant = selectedRestaurant.value;
    if (restaurant == null){
      if (!mounted) return;
      setState(() => _menus = []);
      return;
    }
    setState(() => _loading_active = true);
    final fetchedMenu = await fetchMenu(restaurant.id);
    if (!mounted || selectedRestaurant.value?.id != restaurant.id) return;
    setState(() {
      _menus = fetchedMenu;
      _loading_active = false;
    });
  }

   //oteviraci doba
   String _cas(TimeOfDay t) => '${t.hour}:${t.minute.toString().padLeft(2, '0')}';

   List<(String, dynamic)> vsechnyHodiny(Restaurant r){
      return Day.values.map((day){
        final den = r.openingHours.where((o) => o.day == day);
        final text = den.isEmpty ? (lang == languages[0]) ? cs_lang_data["closed"] : en_lang_data["closed"] : den.map((h) => '${_cas(h.from)} – ${_cas(h.to)}').join(", ");
        return (day.name, text);
      }).toList();
   }
   String _celaOteviraciDoba(Restaurant r) => vsechnyHodiny(r).map((e) => '${e.$1}: ${e.$2}').join('\n');

  @override
  Widget build(BuildContext context) {
      return ValueListenableBuilder<Restaurant?>(
        valueListenable: selectedRestaurant,
        builder: (context, restaurants, _){
        if (restaurants == null) {
        return Column(
          children: [
            // child 2 - MENU txt
            Container(
              width: double.infinity,
              decoration: BoxDecoration(color: isDarkMode ? baseAppCervena : baseAppModra),
              child: Padding(
              padding: const EdgeInsets.only(bottom: 8, top: 8),
              child: Text(
                "MENU",
                textAlign: TextAlign.center,
                style: TextStyle(
                    decoration: TextDecoration.underline,
                    decorationColor: isDarkMode ? Colors.black : Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                    backgroundColor: isDarkMode ? baseAppCervena : baseAppModra,
                    color: isDarkMode ? Colors.black : Colors.white
                  ),
                ),
              ),
            ),
            Expanded(
              child: Center(
                child: Text((lang == languages[0]) ? cs_lang_data["showOnMap"] : en_lang_data["showOnMap"], textAlign: TextAlign.center),
              ),
            ),
          ],
        );
      }

    return ListView(
      children: [
        //child 1 - name of the restaurant
        Container(
            decoration: BoxDecoration(
              color: isDarkMode ? baseAppCervena : baseAppModra),
            child: Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Text(
                restaurants.name,
                textAlign: TextAlign.center,
                style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 25,
                    backgroundColor: isDarkMode ? baseAppCervena : baseAppModra,
                    color: isDarkMode ? Colors.black : Colors.white
                  ),),
              ),
        ),
        Divider(
          thickness: 5, height: 10,
          color: isDarkMode ? titlesUglyCervena : titlesSvetleModra,
          ),

        // child 3 - Oteviraci doba
        Container(
          decoration: BoxDecoration(color: isDarkMode ? baseAppCervena : baseAppModra),
          child: Padding(
            padding: const EdgeInsets.all(4),
            child: Text((lang == languages[0]) ? cs_lang_data["openingHours"] : en_lang_data["openingHours"],
            style: TextStyle(
                decorationColor: isDarkMode ? Colors.black : Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 14,
                backgroundColor: isDarkMode ? baseAppCervena : baseAppModra,
                color: isDarkMode ? Colors.black : Colors.white
              ),
            textAlign: TextAlign.center),)),
        Padding(
          padding: const EdgeInsets.all(4),
          child: Text(_celaOteviraciDoba(restaurants), textAlign: TextAlign.center),),
        Divider(
          thickness: 5, height: 10,
          color: isDarkMode ? titlesUglyCervena : titlesSvetleModra,
          ),

        // child 2 - MENU txt
        Container(
          width: double.infinity,
          decoration: BoxDecoration(color: isDarkMode ? baseAppCervena : baseAppModra),
          child: Padding(
          padding: const EdgeInsets.only(bottom: 8, top: 8),
          child: Text(
            "MENU",
            textAlign: TextAlign.center,
            style: TextStyle(
                decoration: TextDecoration.underline,
                decorationColor: isDarkMode ? Colors.black : Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 18,
                backgroundColor: isDarkMode ? baseAppCervena : baseAppModra,
                color: isDarkMode ? Colors.black : Colors.white
              ),
            ),
          ),
        ),

        //if (restaurants == null)  Center(child: Text('Vyberte restauraci na mapě', textAlign: TextAlign.center)),

        //child 4 - list of menu items
        if (_loading_active) const Center(child: CircularProgressIndicator())
        else
          MenuRowList(menuitems: _menus),
      ],
    );
  }
  );
}}


