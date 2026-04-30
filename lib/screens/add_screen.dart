import 'package:flutter/material.dart';
import '../database_helper.dart';
import '../models/club.dart';
import '../models/member.dart';
import '../models/event.dart';

class AddScreen extends StatefulWidget {
  const AddScreen({super.key});

  @override
  State<AddScreen> createState() => _AddScreenState();
}

class _AddScreenState extends State<AddScreen> {
  int selectedType = 0; // 0=Club, 1=Member, 2=Event

  // controllers
  final name = TextEditingController();
  final role = TextEditingController();
  final title = TextEditingController();
  final location = TextEditingController();
  final category = TextEditingController();
  final emoji = TextEditingController();

  int selectedClubId = 1;

  void save() async {
    if (selectedType == 0) {
      await DatabaseHelper.instance.addClub(
        Club(
          name: name.text,
          category: category.text,
          emoji: emoji.text,
          memberCount: 0,
          colorValue: 0xFF6C5CE7,
        ),
      );
    }

    if (selectedType == 1) {
      await DatabaseHelper.instance.addMember(
        Member(
          name: name.text,
          role: role.text,
          clubId: selectedClubId,
        ),
      );
    }

    if (selectedType == 2) {
      await DatabaseHelper.instance.addEvent(
        ClubEvent(
          title: title.text,
          date: DateTime.now().toString().split(" ")[0],
          location: location.text,
          clubId: selectedClubId,
        ),
      );
    }

    name.clear();
    role.clear();
    title.clear();
    location.clear();
    category.clear();
    emoji.clear();

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Added successfully!")),
    );

    setState(() {});
  }

  Widget buildField() {
    if (selectedType == 0) {
      return Column(
        children: [
          TextField(controller: name, decoration: const InputDecoration(labelText: "Club name")),
          TextField(controller: category, decoration: const InputDecoration(labelText: "Category")),
          TextField(controller: emoji, decoration: const InputDecoration(labelText: "Emoji")),
        ],
      );
    }

    if (selectedType == 1) {
      return Column(
        children: [
          TextField(controller: name, decoration: const InputDecoration(labelText: "Member name")),
          TextField(controller: role, decoration: const InputDecoration(labelText: "Role")),
        ],
      );
    }

    return Column(
      children: [
        TextField(controller: title, decoration: const InputDecoration(labelText: "Event title")),
        TextField(controller: location, decoration: const InputDecoration(labelText: "Location")),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          // SWITCH TYPE
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ChoiceChip(
                label: const Text("Club"),
                selected: selectedType == 0,
                onSelected: (_) => setState(() => selectedType = 0),
              ),
              ChoiceChip(
                label: const Text("Member"),
                selected: selectedType == 1,
                onSelected: (_) => setState(() => selectedType = 1),
              ),
              ChoiceChip(
                label: const Text("Event"),
                selected: selectedType == 2,
                onSelected: (_) => setState(() => selectedType = 2),
              ),
            ],
          ),

          const SizedBox(height: 20),

          // FORM
          buildField(),

          const SizedBox(height: 20),

          ElevatedButton(
            onPressed: save,
            child: const Text("Save"),
          ),
        ],
      ),
    );
  }
}