import 'package:flutter/material.dart';
import 'package:latlong2/latlong.dart';
import 'package:reztaurace/data/map_data.dart';
import 'package:reztaurace/widgets/map.dart';
import '../data/restaurant_data.dart';
import '../states/state_restaurant.dart';

import '../widgets/slideshow.dart';
import '../widgets/circle_list_item.dart';
import '../widgets/menuitem_slideshow.dart';
import 'package:reztaurace/darkMode/setMode.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override

  Widget build(BuildContext context) {
    return ListView(
      children: [
        //child 1 - title text
        const Padding(
          padding: EdgeInsets.all(16),
          child: Text(
              textAlign: TextAlign.center,
              "Domovská stránka"),
        ),

        //child 2 - round icons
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
        const Padding(
          padding: EdgeInsets.all(20),
          child: Text(
              textAlign: TextAlign.left,
              "Explore"),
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
        const Padding(padding: EdgeInsets.all(20),child: Text("Na co máte chuť?")),
        RandomMenuItemsRow(onItemTap: (menuitem, restaurantId) {},)
      ],
    );
  }
}