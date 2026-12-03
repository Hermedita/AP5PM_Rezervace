import 'package:flutter/material.dart';
import 'package:reztaurace/darkMode/setMode.dart';
import 'package:reztaurace/data/lang_data.dart';
import 'package:reztaurace/data/themes/app_themes.dart';
import 'package:reztaurace/data/themes/colors.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'tab1_home.dart';
import 'tab2_map.dart';
import 'tab3_menu.dart';
import 'tab4_calendar.dart';
import 'tab5_settings.dart';

ThemeMode _themeMode = ThemeMode.light;

class TabManager extends StatefulWidget{
  const TabManager({super.key});

  @override
  State<TabManager> createState() => _TabManagerState();
}

class _TabManagerState extends State<TabManager> {
  @override
  void initState(){
    super.initState();
    retrieveThemeMode();
    retrieveLanguage();
  }

  Future<void> retrieveThemeMode() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      if(prefs.getBool("darkMode") != null){
        if(prefs.getBool("darkMode") == true){
          _themeMode = ThemeMode.dark;
        }else{
           _themeMode = ThemeMode.light;
        }
      }
    });
  }

  Future<void> retrieveLanguage() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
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
    });
  }

  Future<void> _toggleMode() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      if(_themeMode == ThemeMode.light){
        _themeMode = ThemeMode.dark;
        prefs.setBool("darkMode", true);
      }else{
        _themeMode = ThemeMode.light;
        prefs.setBool("darkMode", false);
      }
    });
  }

  Future<void> _toggleLanguage() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      if(lang == languages[0]){
        lang = languages[0];
        prefs.setString("language", "cs");
      }else{
        lang = languages[1];
        prefs.setString("language", "en");
      }
    });
  }
  
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      themeMode: _themeMode,
      theme: lightMode,
      darkTheme: darkMode,
      debugShowCheckedModeBanner: false,
      home: DefaultTabController(
        length: 5,
        child: Scaffold(
          appBar: appBar(),
          bottomNavigationBar: SafeArea(
            child: Container(
              decoration: BoxDecoration( //Nastaveni border nad navigation barem
                border: Border(
                  top: BorderSide(
                    color: Colors.black, width: 2
                  )
                )
              ),
              child: TabBar(
                  indicatorColor: isDarkMode ? baseAppCervena : baseAppModra,
                  tabs: [
                    Tab(icon: Icon(Icons.home)),
                    Tab(icon: Icon(Icons.food_bank)),
                    Tab(icon: Icon(Icons.local_restaurant)),
                    Tab(icon: Icon(Icons.calendar_month)),
                    Tab(icon: Icon(Icons.settings))
                  ]
              ),
            ),
          ),
          body: TabBarView(
            children: [
              const Home(),
              const MapaRestauraci(),
              const Menu(),
              const Kalendar(),
              Nastaveni(
                toggleMode: _toggleMode,
                toggleLanguage: _toggleLanguage
                )
            ],
          ),
        ),
      )
    );
  }
}

AppBar appBar() {
    return AppBar(
      title: const Text(
        'Reztaurace',
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold
        ),
      ),
      backgroundColor: (_themeMode == ThemeMode.dark) ? baseAppCervena : baseAppModra,
      centerTitle: true,
      elevation: 0.0,
    );
  }