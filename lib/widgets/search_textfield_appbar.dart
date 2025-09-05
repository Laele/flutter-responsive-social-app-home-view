import 'package:flutter/material.dart';
import 'package:flutter_responsive_social_app/const.dart';

class SearchTextFieldAppBar extends StatelessWidget {
  const SearchTextFieldAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return TextField(
      textAlignVertical: TextAlignVertical.center,
      decoration: InputDecoration(
        filled: true,
        fillColor: Colors.black12,
        prefixIcon: Icon(Icons.search),
        hintText: 'buscar',
        floatingLabelBehavior: FloatingLabelBehavior.never,
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(Const.borderRadiusTextField), borderSide: BorderSide.none),
        focusedBorder: OutlineInputBorder(borderSide: BorderSide.none, borderRadius: BorderRadius.circular(Const.borderRadiusTextField)),
        border: OutlineInputBorder(borderSide: BorderSide.none, borderRadius: BorderRadius.circular(Const.borderRadiusTextField)),
      ),
    );
  }
}
