import 'dart:convert';

import 'package:garibook_test_app/core/data/saved_location.dart';
import 'package:garibook_test_app/core/network/api_client.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SavedLocationRepository {
  final ApiClient apiClient;
  final SharedPreferences prefs;

  SavedLocationRepository({
    required this.apiClient,
    required this.prefs
  });

  static const storagekey = 'saved_locations';


  Future<List<SavedLocation>> searchLocations(String query)=> apiClient.searchLocations(query);

  List<SavedLocation> getSavedLocation(){
    final items = prefs.getStringList(storagekey) ?? [];

    return items.map((e)=> SavedLocation.fromJson(jsonDecode(e) as Map<String, dynamic>,)).toList();
  }

  Future<void> savedLocation(List<SavedLocation> location)async{
    await prefs.setStringList(storagekey, location.map((e)=>jsonEncode(e.toJson())).toList());

  }

}