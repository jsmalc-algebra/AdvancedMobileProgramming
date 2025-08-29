import 'package:hive_flutter/adapters.dart';
import '../Models/sight.dart';

Future<void> hiveInit(String email) async {
  await Hive.openBox(email);
}

List<Sight> getFavorites(Box box) {
  return box.values.cast<Sight>().toList();
}

bool findId(Box box,int id) {
  return box.containsKey(id);
}

void addFavorite(Sight sight,Box box) {
  box.put(sight.id, sight);
}

void removeFavorite(int id,Box box) {
  box.delete(id);
}