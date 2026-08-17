import 'package:flutter/material.dart';

import '../models/contact.dart';
import '../services/storage_service.dart';
import '../widgets/contact_tile.dart';
import 'add_contact_screen.dart';

class ContactListScreen extends StatefulWidget {
  const ContactListScreen({super.key});

  @override
  State<ContactListScreen> createState() =>
      _ContactListScreenState();
}

class _ContactListScreenState
    extends State<ContactListScreen> {

  List<Contact> _contacts = [];

  bool _isLoading = true;

  @override
  void initState() {
    super.initState();

    _loadContacts();
  }

  // Load contacts from local storage
  Future<void> _loadContacts() async {
    final contacts =
    await StorageService.getContacts();

    setState(() {
      _contacts = contacts;
      _isLoading = false;
    });
  }

  // Add new contact
  Future<void> _addContact() async {
    final Contact? newContact =
    await Navigator.push<Contact>(
      context,
      MaterialPageRoute(
        builder: (context) =>
        const AddContactScreen(),
      ),
    );

    if (newContact == null) {
      return;
    }

    setState(() {
      _contacts.add(newContact);
    });

    await StorageService.saveContacts(
      _contacts,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'My Contacts',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),

        centerTitle: true,
      ),

      body: _buildBody(),

      floatingActionButton:
      FloatingActionButton.extended(
        onPressed: _addContact,

        icon: const Icon(
          Icons.add,
        ),

        label: const Text(
          'Add',
        ),
      ),
    );
  }

  Widget _buildBody() {

    // Loading state
    if (_isLoading) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    // Empty state
    if (_contacts.isEmpty) {
      return const Center(
        child: Column(
          mainAxisAlignment:
          MainAxisAlignment.center,

          children: [

            Icon(
              Icons.contacts_outlined,
              size: 80,
              color: Colors.grey,
            ),

            SizedBox(height: 16),

            Text(
              'No contacts yet',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
              ),
            ),

            SizedBox(height: 8),

            Text(
              'Tap the + button to add a contact',
              style: TextStyle(
                color: Colors.grey,
              ),
            ),
          ],
        ),
      );
    }

    // Contact list
    return ListView.builder(
      padding: const EdgeInsets.all(16),

      itemCount: _contacts.length,

      itemBuilder: (context, index) {

        final contact = _contacts[index];

        return ContactTile(
          contact: contact,
        );
      },
    );
  }
}