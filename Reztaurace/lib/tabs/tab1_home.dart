import 'package:flutter/material.dart';
import 'package:latlong2/latlong.dart';
import 'package:reztaurace/data/lang_data.dart';
import 'package:reztaurace/data/map_data.dart';
import 'package:reztaurace/widgets/map.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../data/restaurant_data.dart';
import '../data/themes/colors.dart';
import '../states/state_restaurant.dart';

import '../widgets/slideshow.dart';
import '../widgets/circle_list_item.dart';
import '../widgets/menuitem_slideshow.dart';
import 'package:reztaurace/darkMode/setMode.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
  }

class _HomeState extends State<Home> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => retrieveThemeMode());
    WidgetsBinding.instance.addPostFrameCallback((_) => retrieveLanguage());
  }

  Future<void> retrieveLanguage() async {
    final prefs = await SharedPreferences.getInstance();
    if(prefs.getString("language") != null){
      if(prefs.getString("language") == "cs"){
        setState(() {
          lang = languages[0];
        });
      }else{
        setState(() {
          lang = languages[1];
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        //child 1 - title text
        Container(
            decoration: BoxDecoration(
              color: isDarkMode ? baseAppCervena : baseAppModra),
            child: Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Text(
                (lang == languages[0]) ? cs_lang_data["welcomeToReztaurace"] : en_lang_data["welcomeToReztaurace"],
                textAlign: TextAlign.center,
                style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 25,
                        backgroundColor: isDarkMode ? baseAppCervena : baseAppModra,
                        color: isDarkMode ? Colors.black : Colors.white
                      ),
              ),
            ),
        ),
        Container(
            decoration: BoxDecoration(
              color: isDarkMode ? baseAppCervena : baseAppModra),
            child: Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Text(
                (lang == languages[0]) ? cs_lang_data["whereWillYouGoToday"] : en_lang_data["whereWillYouGoToday"],
                textAlign: TextAlign.center,
                style: TextStyle(
                    //fontWeight: FontWeight.bold,
                    fontSize: 18,
                    backgroundColor: isDarkMode ? baseAppCervena : baseAppModra,
                    color: isDarkMode ? Colors.black : Colors.white
                  ),),
              ),
        ),

        //child 2 - round icons
        const Padding(padding: EdgeInsets.all(16),),
        RowList(
          items: [
            CircleListItem(
                image: isDarkMode ? 'assets/images/icons_tab1/tab2_dark.png' : 'assets/images/icons_tab1/tab2_light.png',
                onTap: (){
                  DefaultTabController.of(context).animateTo(1);
                }),
            CircleListItem(
                image: isDarkMode ? 'assets/images/icons_tab1/tab3_dark.png' : 'assets/images/icons_tab1/tab3_light.png',
                onTap: (){
                  DefaultTabController.of(context).animateTo(2);
                }),
            CircleListItem(
                image: isDarkMode ? 'assets/images/icons_tab1/tab4_dark.png' : 'assets/images/icons_tab1/tab4_light.png',
                onTap: (){
                  DefaultTabController.of(context).animateTo(3);
                }),
          ],
        ),
        Padding(
          padding: EdgeInsets.all(14),
          child: Text(
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
              (lang == languages[0]) ? cs_lang_data["exploreRestaurants"] : en_lang_data["exploreRestaurants"]),
        ),

        //child 3 - slideshow
        ImageSlideshow(
          height: 220,
          slides: [
            for (final r in restaurants)
              SlideItem(
                image: r.image,
                name: r.name,
                place: r.place,

                onTap: () {
                  selectedRestaurant.value = r;
                  DefaultTabController.of(context).animateTo(1);
                  if(restaurantLatLng == null && showMap == false){
                    restaurantLatLng = LatLng(r.lat, r.lng);
                  }else{
                    mapController.move(LatLng(r.lat, r.lng), 13.0);
                  }
                 },
                ),
          ],
        ),

        //child 4 - menulist with restaurantid
        Padding(
          padding: EdgeInsets.all(14),
          child: Text(
            style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              (lang == languages[0]) ? cs_lang_data["homepageMood"] : en_lang_data["homepageMood"],
            textAlign: TextAlign.center
          )
        ),
        RandomMenuItemsRow(
          onItemTap: (menuitem, restaurantId) {
              final restaurant = restaurants.firstWhere((r) => r.id.toString() == restaurantId,);
              selectedRestaurant.value = restaurant;
              DefaultTabController.of(context).animateTo(2);
              if(restaurantLatLng == null && showMap == false){
                restaurantLatLng = LatLng(restaurant.lat, restaurant.lng);
              }else{
                mapController.move(LatLng(restaurant.lat, restaurant.lng), 13.0);
              }
          },

        )
      ],
    );
  }
}