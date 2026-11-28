import 'package:doc/core/utils/styels/styels_manager.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class HomeHeader extends StatelessWidget {
  final String name;
  const HomeHeader({super.key, required this.name});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          //icon button menue
          IconButton(
            onPressed: () {
              Scaffold.of(context).openDrawer();
            },
            icon: Icon(Icons.menu),
          ),

          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('${'Hi'.tr()} $name', style: StyelsManager.bold25Black),
              Text('HowAreYouToday'.tr(), style: StyelsManager.grey17W400),
            ],
          ),
          Container(
            padding: EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.grey.shade300,
              borderRadius: BorderRadius.circular(50),
            ),
            child: Icon(Icons.notifications_none, size: 30),
          ),
        ],
      ),
    );
  }
}
