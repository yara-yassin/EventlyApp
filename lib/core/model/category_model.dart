import 'package:evently_app/core/images/app_images.dart';
import 'package:flutter/material.dart';

class CategoryModel {
  //Attributes:
  int id;
  String name;
  String imageLight;
  String imageDark;
  IconData icon;

  //Constructor:
  CategoryModel({
    required this.id,
    required this.name,
    required this.imageLight,
    required this.imageDark,
    required this.icon,
  });

  static List<CategoryModel> getAllCategories(dynamic localizations) {
    return [
      CategoryModel(
        id: 0,
        name: localizations.all,
        imageLight: "",
        imageDark: "",
        icon: Icons.grid_view_rounded,
      ),
      CategoryModel(
        id: 1,
        name: localizations.sport,
        imageLight: EvenlyAppImages.sportLight,
        imageDark: EvenlyAppImages.sportDark,
        icon: Icons.directions_bike_outlined,
      ),
      CategoryModel(
        id: 2,
        name: localizations.birthday,
        imageLight: EvenlyAppImages.birthdayLight,
        imageDark: EvenlyAppImages.birthdayDark,
        icon: Icons.cake_rounded,
      ),
      CategoryModel(
        id: 3,
        name: localizations.meeting,
        imageLight: EvenlyAppImages.meetingLight,
        imageDark: EvenlyAppImages.meetingDark,
        icon: Icons.laptop_mac_outlined,
      ),

      CategoryModel(
        id: 4,
        name: localizations.bookClub,
        imageLight: EvenlyAppImages.bookClubLight,
        imageDark: EvenlyAppImages.bookClubDark,
        icon: Icons.menu_book_rounded,
      ),
      CategoryModel(
        id: 5,
        name: localizations.exhibition,
        imageLight: EvenlyAppImages.exhibitionLight,
        imageDark: EvenlyAppImages.exhibitionDark,
        icon: Icons.museum_outlined,
      ),
    ];
  }

  static List<CategoryModel> getCategories(dynamic localizations) =>
      getAllCategories(localizations).sublist(1);

  String getCategoryImage(bool isDark) => isDark ? imageDark : imageLight;
}
