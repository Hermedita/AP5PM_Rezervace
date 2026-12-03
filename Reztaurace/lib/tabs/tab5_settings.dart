import 'package:flutter/material.dart';
import 'package:reztaurace/data/lang_data.dart';

import 'package:reztaurace/darkMode/setMode.dart';
import 'package:reztaurace/data/themes/colors.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Nastaveni extends StatefulWidget{
  const Nastaveni({
    super.key,
    required this.toggleMode,
    required this.toggleLanguage
    });

    final void Function() toggleMode;
    final void Function() toggleLanguage;

  @override
  State<Nastaveni> createState() => _NastaveniState();
}

class _NastaveniState extends State<Nastaveni> {

  @override
  void initState(){
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => themeMode());
    WidgetsBinding.instance.addPostFrameCallback((_) => retrieveLanguage());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: settingsBody()
    );
  }

  Column settingsBody() {
    return Column(
        children: [
          NastaveniText(),
          darkModeSettings(),
          languageSettings(),
        ],
      );
  }

Future<void> themeMode() async {
  final prefs = await SharedPreferences.getInstance();
  if(prefs.getBool("darkMode") != null){
    if(prefs.getBool("darkMode") == true){
      setState(() {
        isDarkMode = true;
      });
    }else{
      setState(() {
        isDarkMode = false;
      });
    }
  }
}

Container NastaveniText() {
  return Container(
    width: double.infinity,
    decoration: BoxDecoration(color: isDarkMode ? baseAppCervena : baseAppModra),
    child: Padding(
      padding: const EdgeInsets.only(bottom: 8, top: 8),
      child: Text(
        (lang == languages[0]) ? cs_lang_data["settings"] : en_lang_data["settings"],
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

  Padding darkModeSettings() {
    return Padding(
          padding: const EdgeInsets.only(left: 10.0, top: 10.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: darkModeRowTitle(),
              ),
              Flexible(
                fit: FlexFit.tight,
                child: Padding(
                  padding: const EdgeInsets.only(right: 8.0),
                  child: darkModeRowIcon(),
                ),
              ),
              Flexible(
                fit: FlexFit.tight,
                child: darkModeRowSwitch(),
              ),
            ],
          ),
        );
  }


  Column darkModeRowTitle() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(height: 3),
        Text(
          (lang == languages[0]) ? cs_lang_data["darkMode"] : en_lang_data["darkMode"],
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold
          ),
        ),
      ],
    );
  }

  Column darkModeRowIcon() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        SizedBox(height: 5),
        Icon(isDarkMode ? Icons.dark_mode : Icons.light_mode, size: 30),
      ],
    );
  }

  Column darkModeRowSwitch() {
    return Column(
      children: [
        Switch(value: isDarkMode,
        activeThumbColor: titlesUglyCervena,
        inactiveTrackColor: titlesSvetleModra,
        onChanged: (bool value) {
          setState(()
          {
            isDarkMode = value;
            widget.toggleMode();
          }
        );
        }),
      ],
    );
  }

  Padding languageSettings() {
    return Padding(
          padding: const EdgeInsets.only(left: 10.0, top: 10.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: languageRowTitle(),
              ),
              Flexible(
                fit: FlexFit.tight,
                child: Padding(
                  padding: const EdgeInsets.only(right: 8.0),
                  child: languageRowIcon(),
                ),
              ),
              Flexible(
                fit: FlexFit.tight,
                child: languageRowDropdown(),
              ),
            ],
          ),
        );
  }

  Column languageRowTitle() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(height: 8),
        Text(
            (lang == languages[0]) ? cs_lang_data["language"] : en_lang_data["language"],
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold
          )
        )
      ],
    );
  }

  Column languageRowIcon() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        SizedBox(height: 7),
        Icon(Icons.language, size: 30)
      ],
    );
  }

  Column languageRowDropdown() {
    return Column(
      children: [
        DropdownButton(
          value: lang,
          items: languages.map((String languages){
            return DropdownMenuItem(value: languages, child: Text(languages));
          }).toList(),
          onChanged: (String? newLang){
            setState((){
              lang = newLang!;
              widget.toggleLanguage();
            }
          );
        })
      ],
    );
  }
}