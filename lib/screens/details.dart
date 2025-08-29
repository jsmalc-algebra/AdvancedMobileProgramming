import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:mobile_development_project/Models/sight.dart';
import 'package:mobile_development_project/factories.dart';
import 'package:url_launcher/url_launcher.dart';
import '../app_colors.dart';
import '../services/auth.dart';
import '../services/hive_operations.dart';
import 'dart:io';

class SightDetailScreen extends StatefulWidget {
  final Sight sight;

  const SightDetailScreen({
    super.key,
    required this.sight,
  });

  @override
  State<SightDetailScreen> createState() => _SightDetailScreenState();
}

class _SightDetailScreenState extends State<SightDetailScreen> {
  final AuthService _auth = AuthService();
  late final Box _myBox;

  Future<void> openMap(double lat, double lng, String label) async {
    late String url;

    if (Platform.isAndroid) {
      url = 'geo:$lat,$lng';
      url += '?q=${Uri.encodeComponent(label)}';
    }
    else if (Platform.isIOS) {
      url = 'http://maps.apple.com/?ll=$lat,$lng';
      url += '&q=${Uri.encodeComponent(label)}';
    }
    else {
      url = 'https://www.google.com/maps/search/?api=1&query=$lat,$lng';
      url += '(${Uri.encodeComponent(label)})';
    }


    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    } else {
      throw 'Could not open the map app.';
    }
  }

  @override
  void initState() {
    super.initState();
    _myBox=Hive.box(_auth.getEmail()!);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Main content
          SingleChildScrollView(
            child: Stack(
              children: [
                Column(
                  children: [
                    // Image container
                    Container(
                      height: MediaQuery.of(context).size.height * 0.5,
                      width: double.infinity,
                      child: Stack(
                        children: [
                          // Main image
                          Container(
                            height: double.infinity,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              image: DecorationImage(
                                image: NetworkImage(widget.sight.imageUrl),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),

                          // Back button
                          Positioned(
                            top: MediaQuery.of(context).padding.top + 10,
                            left: 20,
                            child: Container(
                              decoration: BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle,
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black26,
                                    blurRadius: 6,
                                    offset: Offset(0, 1),
                                  ),
                                ],
                              ),
                              child: IconButton(
                                icon: Icon(Icons.arrow_back_ios, color: Colors.black),
                                onPressed: () => Navigator.of(context).pop(),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Content section
                    Container(
                      constraints: BoxConstraints(
                          maxHeight: MediaQuery.of(context).size.height * 0.5
                      ),
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(30),
                          topRight: Radius.circular(30),
                        ),
                      ),
                      transform: Matrix4.translationValues(0, -30, 0),
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(30, 60, 30, 30),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Title
                            Text(
                              widget.sight.title,
                              style: TextStyle(
                                fontSize: 32,
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                              ),
                            ),

                            SizedBox(height: 8),

                            // Location
                            Row(
                              children: [
                                Icon(
                                  Icons.location_on,
                                  color: Colors.grey[600],
                                  size: 20,
                                ),
                                SizedBox(width: 4),
                                Text(
                                  widget.sight.address,
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: Colors.grey[600],
                                  ),
                                ),
                              ],
                            ),

                            SizedBox(height: 20),

                            // Rating section
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Rating',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.black,
                                  ),
                                ),
                                SizedBox(height: 8),
                                Row(
                                  children: [
                                    for (int i=0; i < 5; i++)
                                      Icon(
                                          Icons.star,
                                          color: i < widget.sight.rating ? AppColors.primary : Colors.grey
                                      ),
                                  ],
                                ),
                              ],
                            ),

                            SizedBox(height: 30),

                            // Description
                            Text(
                              widget.sight.description,
                              style: textStyleBlueprint(),
                            ),

                            Spacer(),

                            // Show on maps button
                            Container(
                              width: double.infinity,
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [AppColors.primary, AppColors.secondary],
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                ),
                                borderRadius: BorderRadius.circular(25),
                              ),
                              child: Material(
                                color: Colors.transparent,
                                child: InkWell(
                                  onTap: () async {
                                    try {
                                      await openMap(widget.sight.lat, widget.sight.lng, widget.sight.title);
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        snackBarBlueprint('Opening maps...'),
                                      );
                                    } catch (e) {
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        snackBarBlueprint('Error: $e'),
                                      );
                                    }
                                  },
                                  borderRadius: BorderRadius.circular(25),
                                  child: Padding(
                                    padding: EdgeInsets.symmetric(vertical: 18),
                                    child: Text(
                                      'Show on maps',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 18,
                                        fontWeight: FontWeight.w600,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                ),
                              ),
                            ),

                            SizedBox(height: 30),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),

                // Favorite button
                Positioned(
                  top: MediaQuery.of(context).size.height * 0.5 - 58,
                  right: 20,
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [AppColors.primary, AppColors.secondary],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black26,
                          blurRadius: 8,
                          offset: Offset(0, 2),
                        ),
                      ],
                    ),
                    child: IconButton(
                      icon: Icon(
                        widget.sight.isFavorite
                            ? Icons.favorite
                            : Icons.favorite_border,
                        color: Colors.white,
                      ),
                      onPressed: () {
                        setState(() {
                          if (widget.sight.isFavorite) {
                            removeFavorite(widget.sight.id, _myBox);
                          }
                          else {
                            addFavorite(widget.sight, _myBox);
                          }
                          widget.sight.isFavorite = !widget.sight.isFavorite;
                        });
                        //widget.onFavoriteToggle?.call();
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}