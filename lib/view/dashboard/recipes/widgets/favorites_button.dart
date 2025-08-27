import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../model/dashboard/recipes/diet_item_listing_model.dart';
import '../../../../utils/app_colors.dart';
import '../../../../view_model/dashboard/recipes/recipes_view_model.dart';

class FavoritesButton extends StatefulWidget {
  final Diet diet;

  const FavoritesButton({super.key, required this.diet});

  @override
  State<FavoritesButton> createState() => _FavoritesButtonState();
}

class _FavoritesButtonState extends State<FavoritesButton> {
  @override
  Widget build(BuildContext context) {
    final recipesViewModel = context.watch<RecipesViewModel>();
    return GestureDetector(
      onTap: () {
        setState(() {
          widget.diet.isFavorite = !widget.diet.isFavorite;
        });
        if (widget.diet.isFavorite) {
          recipesViewModel.addFavorites(context, widget.diet);
        } else {
          recipesViewModel.removeFavorites(context, widget.diet);
        }
      },
      child: Icon(
        widget.diet.isFavorite ? Icons.favorite_outlined : Icons.favorite_border_outlined,
        color: AppColors.redCherry,
      ),
    );
  }
}
