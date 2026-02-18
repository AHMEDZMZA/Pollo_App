import 'package:flutter/material.dart';
import 'package:pollo_app/core/sources/app_colors.dart';
import 'package:pollo_app/features/slide_menu/about_view.dart';
import 'package:pollo_app/features/slide_menu/contact_us_view.dart';
import 'package:pollo_app/features/slide_menu/setting_view.dart';

import 'my_ads_view.dart';

class SideMenu extends StatelessWidget {
  const SideMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          SizedBox(
            width: double.infinity,
            height: 160,
            child: Image.asset("assets/images/drawer.png", fit: BoxFit.cover),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            child: Column(
              children: [
                GestureDetector(
                  onTap: () {},
                  child: Row(
                    children: [
                      Icon(Icons.person, size: 30, color: AppColors.primary),
                      SizedBox(width: 16),
                      Text(
                        "Profile",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 15),
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => MyAdsView()),
                    );
                  },
                  child: Row(
                    children: [
                      Icon(
                        Icons.adobe_outlined,
                        size: 30,
                        color: AppColors.primary,
                      ),
                      SizedBox(width: 16),
                      Text(
                        "My Ads",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 15),
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => ContactUsView()),
                    );
                  },
                  child: Row(
                    children: [
                      Icon(Icons.phone, size: 30, color: AppColors.primary),
                      SizedBox(width: 16),
                      Text(
                        "Contact Us",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 15),
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => AboutView()),
                    );
                  },
                  child: Row(
                    children: [
                      Icon(
                        Icons.add_box_outlined,
                        size: 30,
                        color: AppColors.primary,
                      ),
                      SizedBox(width: 16),
                      Text(
                        "About",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 15),
                GestureDetector(
                  onTap: () {},
                  child: Row(
                    children: [
                      Icon(
                        Icons.notification_add,
                        size: 30,
                        color: AppColors.primary,
                      ),
                      SizedBox(width: 16),
                      Text(
                        "Blog",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 15),
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => SettingView()),
                    );
                  },
                  child: Row(
                    children: [
                      Icon(Icons.settings, size: 30, color: AppColors.primary),
                      SizedBox(width: 16),
                      Text(
                        "Settings",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 300),
          Padding(
            padding: const EdgeInsets.all(16),
            child: GestureDetector(
              onTap: () {},
              child: Row(
                children: [
                  Icon(Icons.login, size: 30, color: AppColors.primary),
                  SizedBox(width: 16),
                  Text(
                    "Log Out",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
