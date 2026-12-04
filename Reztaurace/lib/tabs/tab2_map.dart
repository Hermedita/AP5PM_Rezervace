import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';
import 'package:reztaurace/data/themes/colors.dart';
import 'package:reztaurace/widgets/map.dart';

import 'package:sliding_up_panel/sliding_up_panel.dart';

import 'package:reztaurace/widgets/call_button.dart';

import 'package:reztaurace/states/state_restaurant.dart';

import 'package:reztaurace/models/restaurant.dart';

import 'package:reztaurace/darkMode/setMode.dart';
import 'package:reztaurace/data/map_data.dart';
import 'package:reztaurace/data/lang_data.dart';

import '../models/openingDay_enum.dart';

class MapaRestauraci extends StatefulWidget{
  const MapaRestauraci({super.key});

  @override
  State<MapaRestauraci> createState() => _MapaRestauraciState();
}

class _MapaRestauraciState extends State<MapaRestauraci> {
  var _loading_active = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => getLocationPermission(false));
    retrieveThemeMode();
  }

  @override
  void dispose() {
    super.dispose();
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: showMap ? mapView() : permissionNotGiven()
      )
    );
  }

  Column permissionNotGiven(){
    return Column(
      children: [
        MapText(),
        locationInfoTitle(),
        locationInfo(),
        locationInfoImage(),
        SizedBox(height: 10),
        if (_loading_active) const Center(child: CircularProgressIndicator()),
        SizedBox(height: 10),
        shareLocationButton(),
        SizedBox(height: 10),
        showMapButton()
      ],
    );
  }

Container MapText() {
  return Container(
    width: double.infinity,
    decoration: BoxDecoration(color: isDarkMode ? baseAppCervena : baseAppModra),
    child: Padding(
      padding: const EdgeInsets.only(bottom: 8, top: 8),
      child: Text(
        (lang == languages[0]) ? cs_lang_data["map"] : en_lang_data["map"],
        textAlign: TextAlign.center,
        style: TextStyle(
          decorationColor: isDarkMode ? Colors.black : Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 18,
          color: isDarkMode ? Colors.black : Colors.white,
        ),
      ),
    ),
  );
}
  Stack mapView(){
    var borderRadius = BorderRadius.only(topLeft: Radius.circular(24.0), topRight: Radius.circular(24.0));
    return Stack(
      children: [
        map(),
        slideUpPanel(borderRadius),
        MapText(),
        locationGiven ? floatingButtonLocationGiven() : floatingButtonLocationNotGiven(),
        ],
    );
  }

  Container floatingButtonLocationNotGiven() {
    return Container(
      margin: const EdgeInsets.only(top: 50.0, left: 8.0),
      child: FloatingActionButton(
        backgroundColor: isDarkMode ? titlesUglyCervena : titlesSvetleModra,
        onPressed: () => {
          setState(() {
            showMap = false;
          })
        },
        child:
          Icon(Icons.location_off, color: isDarkMode ? Colors.white : Colors.grey.shade800),
      ),
    );
  }

  Container floatingButtonLocationGiven() {
    return Container(
      margin: const EdgeInsets.only(top: 50.0, left: 8.0),
      child: FloatingActionButton(
        backgroundColor: isDarkMode ? titlesUglyCervena : titlesSvetleModra,
        onPressed: () => {
          setState(() {
            mapController.move(LatLng(initialLatitude, initialLongitude), zoom);
          })
        },
        child:
          Icon(Icons.location_searching, color: isDarkMode ? Colors.white : Colors.grey.shade800),
      ),
    );
  }

  Padding showMapButton() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.green,
          minimumSize: Size(250, 60)
          ),
        onPressed:() => {
          setState(() {
            showMap = true;
          })
        },
        child: Text(
          (lang == languages[0]) ? cs_lang_data["goToMap"] : en_lang_data["goToMap"],
          style: TextStyle(
              color: Colors.white,
              fontSize: 21
          ),
        ),
      ),
    );
  }

  ElevatedButton shareLocationButton() {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.amber,
        minimumSize: Size(250, 60)
        ),
      onPressed:() => getLocationPermission(true),
      child: Text(
        (lang == languages[0]) ? cs_lang_data["shareLocation"] : en_lang_data["shareLocation"],
        style: TextStyle(
            color: Colors.black,
            fontSize: 21
        ),
      ),
    );
  }

  Expanded locationInfoImage() {
    return Expanded(
      child: Center(
          child: Padding(
            padding: const EdgeInsets.only(left: 40, right: 40),
            child: Image(
                image: AssetImage("assets/images/restaurant_location.png")
            ),
          )
      ),
    );
  }

  Center locationInfo() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Text(
          textAlign: TextAlign.center,
          (lang == languages[0]) ? cs_lang_data["noPermissionInfo"] : en_lang_data["noPermissionInfo"],
          style: TextStyle(
              fontSize: 20
          ),
        ),
      ),
    );
  }

  Center locationInfoTitle() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Text(
          (lang == languages[0]) ? cs_lang_data["locationInfo"] : en_lang_data["locationInfo"],
          style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold
          ),
        ),
      ),
    );
  }

  SlidingUpPanel slideUpPanel(BorderRadius borderRadius) {
    return SlidingUpPanel(
      color: isDarkMode ? Colors.grey.shade900 : Colors.white,
      backdropEnabled: true,
      borderRadius: borderRadius,
      collapsed: collapsedPanel(),
      panelBuilder: (ScrollController sc) => changeRestaurant(sc),
      maxHeight: MediaQuery.sizeOf(context).height * 0.66,
      minHeight: MediaQuery.sizeOf(context).height * 0.13,
    );
  }

  Center collapsedPanel() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Divider(height: 20, indent: 150, endIndent: 150),
        ],
      ),
    );
  }

  ValueListenableBuilder<Restaurant?> changeRestaurant(ScrollController sc) {
    return ValueListenableBuilder<Restaurant?>(
        valueListenable: selectedRestaurant,
        builder: (context, restaurant, _){
          if (restaurant == null) {
            return Center(child: Text((lang == languages[0]) ? cs_lang_data["showOnMap"] : en_lang_data["showOnMap"]));
          }
          restaurantLatLng = LatLng(restaurant.lat, restaurant.lng);
          return ListView(
            controller: sc,
            physics: AlwaysScrollableScrollPhysics(),
            children: [
            restaurantNameRow(restaurant),
            SizedBox(height: 20),
            addressRow(restaurant),
            SizedBox(height: 20),
            openingHoursRow(restaurant),
            SizedBox(height: 20),
            descriptionRow(restaurant),
            SizedBox(height: 20),
            buttonRow(restaurant),
          ],
        );
      },
    );
  }

  Container restaurantNameRow(Restaurant restaurant) {
    return Container(
      color: isDarkMode ? titlesUglyCervena : titlesSvetleModra,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(height: 85),
          Text(
            restaurant.name,
            style: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.bold)
          ),
        ],
      ),
    );
  }

  Row addressRow(Restaurant restaurant) {
    return Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(width: 20,),
          Text(
          (lang == languages[0]) ? cs_lang_data["address"] : en_lang_data["address"],
            style: TextStyle(
              fontSize: 26
            )
          ),
        Text(
          restaurant.place,
          style: TextStyle(
            fontSize: 24
          ),
        ),
      ],
    );
  }

  Row openingHoursRow(Restaurant restaurant) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Column(
          children: [
            Text(
              (lang == languages[0]) ? cs_lang_data["todaysOpeningHours"] : en_lang_data["todaysOpeningHours"],
              //"Dnešní otevírací doba: ",
              style: TextStyle(fontSize: 24),
              softWrap: true,
            ),
            Text(
              _todayHours(restaurant),
              style: TextStyle(
                  fontSize: 24
              ),
            ),
          ],
        )
      ],
    );
  }

  Row descriptionRow(Restaurant restaurant) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Flexible(
          child: Column(
            children: [
              Center(
                child: Text(
                  (lang == languages[0]) ? cs_lang_data["description"] : en_lang_data["description"],
                  style: TextStyle(
                    fontSize: 24),
                  ),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 20.0, right: 20.0),
                child: Text(
                  (lang == languages[0]) ? restaurant.csDescription : restaurant.enDescription,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                  fontSize: 20),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Expanded buttonRow(Restaurant restaurant) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.only(bottom: 20.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            menuButton(
            onTap:(){
            DefaultTabController.of(context).animateTo(2);
            }),
            CallButton(phone: restaurant.phone),
          ],
        ),
      ),
    );
  }

  ElevatedButton menuButton({required Null Function() onTap}) {
    return ElevatedButton.icon(
      style: ElevatedButton.styleFrom(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        backgroundColor: isDarkMode ? Colors.white : Colors.black,
        minimumSize: Size(105, 60),
        iconSize: 40,
        iconColor: isDarkMode ? Colors.grey.shade900 : Colors.white,
        textStyle: TextStyle(
          fontSize: 20)
        ),
      icon: const Icon(Icons.menu_book),
      onPressed: () => { DefaultTabController.of(context).animateTo(2)},
      label: Text("Menu", style: TextStyle(color: isDarkMode ? Colors.grey.shade900 : Colors.white)),
    );
  }

  //dnesni oteviraci doba
  String _todayHours(Restaurant r) {
      final today = Day.values[DateTime.now().weekday - 1]; // enum order PO, UT, ST, CT, PA, SO, NE
      final matches = r.openingHours.where((o) => o.day == today);
        if (matches.isEmpty) return (lang == languages[0]) ? cs_lang_data["closedToday"] : en_lang_data["closedToday"];
        final h = matches.first;
      String f(TimeOfDay t) => '${t.hour}:${t.minute.toString().padLeft(2, '0')}';
      return '${f(h.from)} – ${f(h.to)}';
    }

  Future<void> getLocationPermission(bool isBtn) async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return Future.error('Location services are disabled.');
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        if(!mounted) return;
        return Future.error('Location permissions are denied');
      }else if(permission == LocationPermission.deniedForever){
        if(isBtn){
          Geolocator.openAppSettings();
        }
        if(!mounted) return;
        return Future.error(
            'Location permissions are permanently denied, we cannot request permissions.');
      }else{
        Position? position = await Geolocator.getLastKnownPosition();
        if(position == null){
          setState(() => _loading_active = true);
          position = await Geolocator.getCurrentPosition();
        }
        setState(() {
          _loading_active = false;
          initialLatitude = position!.latitude;
          initialLongitude = position.longitude;
          zoom = 13.0;
          locationGiven = true;
          showMap = true;
        });
      }
    }

    if (permission == LocationPermission.deniedForever) {
      if(isBtn){
        Geolocator.openAppSettings();
      }
      if(!mounted) return;
      return Future.error(
          'Location permissions are permanently denied, we cannot request permissions.');
    }else{
      Position? position = await Geolocator.getLastKnownPosition();
      if(position == null){
        setState(() => _loading_active = true);
        position = await Geolocator.getCurrentPosition();
      }
      setState((){
        _loading_active = false;
        initialLatitude = position!.latitude;
        initialLongitude = position.longitude;
        zoom = 13.0;
        locationGiven = true;
        showMap = true;
      });
    }
  }
}