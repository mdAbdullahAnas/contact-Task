import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/contact.dart';

class StorageService {
  static const String _contactsKey = 'contacts';

  // Get all contacts
  static Future<List<Contact>> getContacts() async {
    final prefs = await SharedPreferences.getInstance();

    final String? data = prefs.getString(_contactsKey);

    if (data == null || data.isEmpty) {
      return [];
    }

    final List<dynamic> jsonList = jsonDecode(data);

    return jsonList
        .map((json) => Contact.fromJson(json))
        .toList();
  }

  // Save all contacts
  static Future<void> saveContacts(
      List<Contact> contacts,
      ) async {
    final prefs = await SharedPreferences.getInstance();

    final List<Map<String, dynamic>> jsonList =
    contacts.map((contact) => contact.toJson()).toList();

    final String data = jsonEncode(jsonList);

    await prefs.setString(_contactsKey, data);
  }
}