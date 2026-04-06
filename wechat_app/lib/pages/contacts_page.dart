import 'package:flutter/material.dart';
import '../models/chat_model.dart';

class ContactsPage extends StatefulWidget {
  const ContactsPage({super.key});

  @override
  State<ContactsPage> createState() => _ContactsPageState();
}

class _ContactsPageState extends State<ContactsPage> {
  final TextEditingController _searchController = TextEditingController();
  List<Contact> _filteredContacts = ContactModel.contacts;

  void _filterContacts(String query) {
    setState(() {
      if (query.isEmpty) {
        _filteredContacts = ContactModel.contacts;
      } else {
        _filteredContacts = ContactModel.contacts
            .where((contact) => contact.name.contains(query))
            .toList();
      }
    });
  }

  Map<String, List<Contact>> get _groupedContacts {
    final Map<String, List<Contact>> grouped = {};
    for (var contact in _filteredContacts) {
      final letter = contact.letter;
      if (!grouped.containsKey(letter)) {
        grouped[letter] = [];
      }
      grouped[letter]!.add(contact);
    }
    return Map.fromEntries(
      grouped.entries.toList()..sort((a, b) => a.key.compareTo(b.key)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('通讯录'),
        centerTitle: true,
        backgroundColor: const Color(0xFF07C160),
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            color: Colors.grey[100],
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: '搜索',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(horizontal: 16),
              ),
              onChanged: _filterContacts,
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: _groupedContacts.length,
              itemBuilder: (context, index) {
                final letter = _groupedContacts.keys.elementAt(index);
                final contacts = _groupedContacts[letter]!;
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      color: Colors.grey[200],
                      width: double.infinity,
                      child: Text(
                        letter,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Colors.grey[700],
                        ),
                      ),
                    ),
                    ...contacts.map(
                      (contact) => ListTile(
                        leading: CircleAvatar(
                          backgroundImage: NetworkImage(contact.avatarUrl),
                          radius: 22,
                        ),
                        title: Text(
                          contact.name,
                          style: const TextStyle(fontSize: 16),
                        ),
                        onTap: () {},
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }
}
