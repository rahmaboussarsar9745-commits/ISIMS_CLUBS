import 'package:flutter/material.dart';
import '../database_helper.dart';
import '../models/club.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  List<Club> clubs = [];

  void load() async {
    clubs = await DatabaseHelper.instance.getClubs();
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    load();
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: clubs.length,
      itemBuilder: (context, i) {
        final c = clubs[i];

        return Card(
          color: Color(c.colorValue).withOpacity(0.2),
          child: ListTile(
            leading: Text(c.emoji, style: const TextStyle(fontSize: 25)),
            title: Text(c.name),
            subtitle: Text('${c.category} • ${c.memberCount} members'),
            trailing: IconButton(
              icon: const Icon(Icons.delete),
              onPressed: () async {
                await DatabaseHelper.instance.deleteClub(c.id!);
                load();
              },
            ),
          ),
        );
      },
    );
  }
}