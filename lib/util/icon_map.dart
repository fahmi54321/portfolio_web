import 'package:flutter/material.dart';

/// Memetakan nama ikon pada JSON ke IconData agar data tetap berupa teks.
IconData iconFromName(String name) {
  switch (name) {
    case 'phone_iphone':
      return Icons.phone_iphone_rounded;
    case 'android':
      return Icons.android_rounded;
    case 'account_tree':
      return Icons.account_tree_rounded;
    case 'mail':
      return Icons.mail_outline_rounded;
    case 'chat':
      return Icons.chat_bubble_outline_rounded;
    case 'business_center':
      return Icons.business_center_outlined;
    case 'code':
      return Icons.code_rounded;
    case 'menu_book':
      return Icons.menu_book_outlined;
    default:
      return Icons.link_rounded;
  }
}

IconData iconForLink(String type) {
  switch (type) {
    case 'playstore':
      return Icons.shop_two_outlined;
    case 'appstore':
      return Icons.apple_rounded;
    case 'cv':
      return Icons.description_outlined;
    default:
      return Icons.open_in_new_rounded;
  }
}
