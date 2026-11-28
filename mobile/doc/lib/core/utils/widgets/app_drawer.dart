import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    bool isLangAr = context.locale.languageCode == "ar";
    return Drawer(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SwitchListTile(
            value: isLangAr,
            onChanged: (value) async {
              Navigator.pop(context);
              if (isLangAr) {
                await context.setLocale(const Locale("en"));
              } else {
                await context.setLocale(const Locale("ar"));
              }
            },
            activeThumbColor: Colors.blue,
            title: Text("lang".tr()),
            secondary: Icon(Icons.language),
            subtitle: Text(isLangAr ? "عربى" : "English"),
          ),
        ],
      ),
    );
  }
}
