import 'package:flutter/material.dart';
import '../database_helper.dart';
import '../models/event.dart';

class Events extends StatefulWidget {
  const Events({super.key});

  @override
  State<Events> createState() => _EventsState();
}

class _EventsState extends State<Events> {
  List<ClubEvent> events = [];

  void load() async {
    events = await DatabaseHelper.instance.getEvents();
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
      itemCount: events.length,
      itemBuilder: (context, i) {
        final e = events[i];

        return Card(
          child: ListTile(
            title: Text(e.title),
            subtitle: Text('${e.date} • ${e.location}'),
            trailing: IconButton(
              icon: const Icon(Icons.delete),
              onPressed: () async {
                await DatabaseHelper.instance.deleteEvent(e.id!);
                load();
              },
            ),
          ),
        );
      },
    );
  }
}