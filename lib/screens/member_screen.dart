import 'package:flutter/material.dart';
import '../database_helper.dart';
import '../models/member.dart';

class Members extends StatefulWidget {
  const Members({super.key});

  @override
  State<Members> createState() => _MembersState();
}

class _MembersState extends State<Members> {
  List<Member> members = [];

  void load() async {
    members = await DatabaseHelper.instance.getMembers();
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
      itemCount: members.length,
      itemBuilder: (context, i) {
        final m = members[i];

        return ListTile(
          leading: const Icon(Icons.person),
          title: Text(m.name),
          subtitle: Text(m.role),
          trailing: IconButton(
            icon: const Icon(Icons.delete),
            onPressed: () async {
              await DatabaseHelper.instance.deleteMember(m.id!);
              load();
            },
          ),
        );
      },
    );
  }
}