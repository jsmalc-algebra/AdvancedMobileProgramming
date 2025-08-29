import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:lottie/lottie.dart';
import 'package:mobile_development_project/Models/sight.dart';
import 'package:mobile_development_project/factories.dart';
import 'package:mobile_development_project/services/hive_operations.dart';
import 'package:mobile_development_project/services/requests.dart';
import '../app_colors.dart';
import '../services/auth.dart';

class NavigationExample extends StatefulWidget {
  const NavigationExample({super.key});

  @override
  State<NavigationExample> createState() => _NavigationExampleState();
}

class _NavigationExampleState extends State<NavigationExample> {
  int currentPageIndex = 0;
  final List<String> _titles = ['Places','Favorites','My profile'];
  late final List<Sight> _sights;
  late Future<List<Sight>> _sightsFuture;
  final AuthService _auth = AuthService();
  late final Box _myBox;

  Future<List<Sight>> loadAllData() async {
    _sights =await fetchAllSights();
    List<Sight> favorites = getFavorites(_myBox);

    for (Sight sight in _sights) {
      if(favorites.isEmpty) {sight.isFavorite = false;}

      else{sight.isFavorite = findId(_myBox, sight.id);}
    }

    return _sights;
}

  Future<void> _reauth(AuthService auth) async {
    final emailController = TextEditingController();
    final passwordController = TextEditingController();

    showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => AlertDialog(
          title: Text('Confirm Identity'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: emailController,
                decoration: InputDecoration(
                  hintText: 'Email',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                ),
              ),

              SizedBox(height: 15),
              TextFormField(
                controller: passwordController,
                obscureText: true,
                decoration: InputDecoration(
                  hintText: 'Password',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                ),
              ),
            ],
          ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text('Cancel'),
              ),
              TextButton(
                  onPressed: () async {
                    try {
                      await auth.reauthenticateAndDelete(
                          emailController.text.trim(),
                          passwordController.text
                      );

                      Navigator.pop(context);

                      WidgetsBinding.instance.addPostFrameCallback((_) {
                        Navigator.of(context).pop();
                      });
                    } catch (e) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                            content: Text('Error deleting account: ${e.toString()}'),
                        ),
                      );
                    }
                  },
                  child: Text('Delete Account', style: TextStyle(color: Colors.red)),
              ),
            ],
        ),
    );
  }

  @override
  void initState() {
    super.initState();
    _myBox=Hive.box(_auth.getEmail()!);
    _sightsFuture=loadAllData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:Text(
          _titles[currentPageIndex ],
          style: TextStyle(fontSize: 32, fontWeight: FontWeight.w600),
        ),
        automaticallyImplyLeading: false,
      ),

      bottomNavigationBar: NavigationBar(
        onDestinationSelected: (int index) {
          setState(() {
            currentPageIndex = index;
          });
        },
        indicatorColor: AppColors.primary,
        selectedIndex: currentPageIndex,
        destinations: const <Widget>[
          NavigationDestination(
            selectedIcon: Icon(Icons.house),
            icon: Icon(Icons.house_outlined),
            label: 'Home',
          ),
          NavigationDestination(
            selectedIcon: Icon(Icons.favorite),
            icon: Icon(Icons.favorite_border),
            label: 'Favourites',
          ),
          NavigationDestination(
            selectedIcon: Icon(Icons.person),
            icon: Icon(Icons.person_outlined),
            label: 'Profile',
          ),
        ],
      ),
      body: <Widget>[
        /// Sights page
        FutureBuilder(
            future: _sightsFuture,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return Center(
                  child: Lottie.asset(
                    'app_assets/animations/loading_sights.json',
                    width: 100,
                    height: 100,
                    repeat: true
                  ),
                );
              }

              if(snapshot.hasError) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image(image: AssetImage('app_assets/images/error_404_image.png')),
                      Text(
                        'There was an error.',
                        style: TextStyle(
                          color: AppColors.text,
                          fontWeight: FontWeight.w900,
                          fontSize: 20,
                        )),
                      Text('Please try again later or check your internet connection.',textAlign: TextAlign.center,)
                    ],
                  ),
                );
              }

              if(!snapshot.hasData || snapshot.data!.isEmpty) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image(image: AssetImage('app_assets/images/empty_favorites.png')),
                      Text(
                          'No places found',
                        style: TextStyle(
                          color: AppColors.text,
                          fontWeight: FontWeight.w900,
                          fontSize: 20,
                        ),
                      ),
                      Text('Try to refresh the screen or check later.',textAlign: TextAlign.center,)
                    ],
                  ),
                );
              }

              return ListView.builder(
                itemCount: snapshot.data!.length,
                itemBuilder: (context,index) {
                  final sight = snapshot.data![index];
                  return cardBlueprint(sight,context, () {
                    setState(() {
                      if (sight.isFavorite) {
                        removeFavorite(sight.id, _myBox);
                      }
                      else {
                        addFavorite(sight, _myBox);
                      }
                      sight.isFavorite = !sight.isFavorite;
                    });
                  });
                }
              );
            },
        ),

        /// Favourites page
        ValueListenableBuilder(
          valueListenable: _myBox.listenable(),
          builder: (context, Box box, _) {
            final favorites = getFavorites(box);

            if (favorites.isEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image(image: AssetImage('app_assets/images/empty_favorites.png')),
                    Text(
                      'There are no favorites yet...',
                      style: TextStyle(
                        color: AppColors.text,
                        fontWeight: FontWeight.w900,
                        fontSize: 20,
                      ),
                    ),
                    Text(
                      'Here you will see all your favorite sights. '
                          'Mark them as favorite by pressing the heart icon.',
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              );
            }
            else {for (var sight in favorites) {
              sight.isFavorite = true;
            }}
            return ListView.builder(
              itemCount: favorites.length,
              itemBuilder: (context, index) {
                final sight = favorites[index];
                return cardBlueprint(sight, context, () {
                  if (sight.isFavorite) {
                    removeFavorite(sight.id, box);
                  } else {
                    addFavorite(sight, box);
                  }
                });
              },
            );
          },
        ),


        /// Settings page
        Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CircleAvatar(
                        radius: 60,
                        child: Icon(
                          Icons.person,
                          size: 60,
                        ),
                      ),

                      SizedBox(height: 30,),

                      Text(
                        'John Doe',
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: AppColors.text
                        ),
                      ),
                      SizedBox(height: 10,),

                      Text(
                        _auth.getEmail() ?? 'Error fetching email',
                        style: TextStyle(
                          fontSize: 16,
                          color: AppColors.text
                        ),
                      ),

                      SizedBox(height: 40,),
                    ],
                  )),

              Column(
                children: [
                  Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                          colors: [AppColors.primary, AppColors.secondary],
                      ),
                      borderRadius: BorderRadius.circular(25),
                    ),
                    padding: EdgeInsets.all(2),
                    child: Container(
                      decoration: BoxDecoration(
                        color: AppColors.background,
                        borderRadius: BorderRadius.circular(23)
                      ),
                      child: InkWell(
                        onTap: () async {
                            await _reauth(_auth);
                        },
                        borderRadius: BorderRadius.circular(23),
                        child: Padding(
                            padding: EdgeInsets.symmetric(vertical: 15),
                          child: Text(
                            'Deactivate',
                            style: TextStyle(color: AppColors.primary, fontSize: 16, fontWeight: FontWeight.w600),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ),
                    ),
                  ),
                  
                  SizedBox(height: 15,),
                  
                  Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [AppColors.primary,AppColors.secondary],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: () async {
                         await _auth.logout();
                         if (mounted && Navigator.of(context).canPop()) {
                           Navigator.of(context).pop();
                         }
                        },
                        borderRadius: BorderRadius.circular(100),
                        child: Padding(
                          padding: EdgeInsets.symmetric(vertical: 15, horizontal: 30),
                          child: Text(
                            'Sign Out',
                            style: TextStyle(color: AppColors.background, fontSize: 16, fontWeight: FontWeight.w600),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ),
                    ),
                  )
                ],
              )
            ],
          ),
        )
      ][currentPageIndex],
    );
  }
}