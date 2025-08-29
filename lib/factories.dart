import 'package:flutter/material.dart';
import 'package:mobile_development_project/screens/details.dart';
import 'Models/sight.dart';
import 'app_colors.dart';

AppBar appBarBlueprint(String title, BuildContext context) {
  return AppBar(
    leading: IconButton(
        onPressed: () => Navigator.pop(context),
        icon: Icon(Icons.arrow_back_ios)
    ),
    title: Text(title, style: TextStyle(color: AppColors.text, fontWeight: FontWeight.w600),),
    centerTitle: true,
  );
}

SnackBar snackBarBlueprint(String message) {
  return SnackBar(
    backgroundColor: Colors.transparent,
    elevation: 0,
    content: Center(
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
        decoration: BoxDecoration(
          color: AppColors.background,
          borderRadius: BorderRadius.circular(200),
          border: Border.all(color: AppColors.secondary, width: 2),
        ),
        child: Center(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.info, color: AppColors.secondary),
              SizedBox(width: 20),
              Text(
                message,
                style: TextStyle(color: AppColors.text),
              )
            ],
          ),
        ),
      ),
    ),
  );
}

TextStyle textStyleBlueprint(){
  return TextStyle(color: AppColors.text, fontSize: 16, fontWeight: FontWeight.w600);
}

GestureDetector cardBlueprint(Sight sight,BuildContext context,VoidCallback onFavoriteToggle) {
  return GestureDetector(
    onTap: () => Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => SightDetailScreen(sight: sight))
    ),
    child: Card(
      child: Container(
        decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [AppColors.primary,AppColors.secondary],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            )),
        child: IntrinsicHeight(
          child: Row(
            children: [
              Expanded(
                flex: 1,
                child: Container(
                  margin: EdgeInsets.all(10),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      image: DecorationImage(
                        image: NetworkImage(sight.imageUrl),
                        fit: BoxFit.cover,
                      )
                  ),
                ),
              ),

              Expanded(
                  flex: 1,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                              sight.title,
                              style:TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold
                              ))
                          ,
                          GestureDetector(
                            onTap: onFavoriteToggle,
                            child: Icon(
                              sight.isFavorite ? Icons.favorite : Icons.favorite_border,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                      Text(
                        sight.address,
                        style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold
                        ),
                      ),
                      Text(
                        '${sight.lat}, ${sight.lng}',
                        style: TextStyle(color: Colors.white),
                      ),
                      SizedBox(height: 30,),
                      Row(
                        children: [
                          for (int i=0; i < 5; i++)
                            Icon(
                                Icons.star,
                                color: i < sight.rating ? Colors.yellowAccent : Colors.grey
                            ),
                        ],
                      ),
                    ],
                  )
              )
            ],
          ),
        ),
      ),
    ),
  );
}