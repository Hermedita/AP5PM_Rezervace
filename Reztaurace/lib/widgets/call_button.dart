import 'package:flutter/material.dart';
import 'package:reztaurace/darkMode/setMode.dart';
import 'package:reztaurace/data/lang_data.dart';
import 'package:url_launcher/url_launcher.dart';

class CallButton extends StatelessWidget{
  final String phone;
  const CallButton({super.key, required this.phone});

  Future<void> _makePhoneCall(BuildContext context) async {
    final launchUri = Uri(scheme: 'tel', path: phone);
    await launchUrl(launchUri);
  }

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      icon: Icon(Icons.local_phone),
      style: ElevatedButton.styleFrom(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20)
        ),
        backgroundColor: Colors.green,
        minimumSize: Size(105, 60),
        iconSize: 40,
        iconColor: isDarkMode ? Colors.grey.shade900 : Colors.white,
        textStyle: TextStyle(
          fontSize: 20
        )
      ),
      onPressed: phone.isEmpty ? null : () => _makePhoneCall(context),
      label: Text((lang == languages[0]) ? cs_lang_data["call"] : en_lang_data["call"], style: TextStyle(color: isDarkMode ? Colors.grey.shade900 : Colors.white))
    );
  }
}