import 'package:flutter/material.dart';

import '../services/api_service.dart';

class UsersScreen
    extends StatefulWidget {

  const UsersScreen({
    super.key,
  });

  @override
  State<UsersScreen>
      createState() =>
          _UsersScreenState();
}

class _UsersScreenState
    extends State<UsersScreen> {

  List<dynamic> users = [];

  bool isLoading = true;

  @override
  void initState() {

    super.initState();

    loadUsers();
  }

  Future<void> loadUsers()
  async {

    final data =

        await ApiService
            .getUsers();

    setState(() {

      users = data;

      isLoading = false;
    });
  }

  @override
  Widget build(
      BuildContext context) {

    return Scaffold(

      appBar: AppBar(

        title: const Text(
          "Users Management",
        ),
      ),

      body:

          isLoading

          ? const Center(
              child:
                  CircularProgressIndicator(),
            )

          : ListView.builder(

              itemCount:
                  users.length,

              itemBuilder:
                  (context, index) {

                final user =
                    users[index];

                return Card(

                  margin:
                      const EdgeInsets
                          .all(10),

                  child: ListTile(

                    leading:
                        const CircleAvatar(

                      child: Icon(
                        Icons.person,
                      ),
                    ),

                    title: Text(

                      user["fullName"] ??
                          "No Name",
                    ),

                    subtitle: Text(

                      user["email"] ??
                          "",
                    ),

                    trailing:
                        IconButton(

                      icon: const Icon(

                        Icons.delete,

                        color:
                            Colors.red,
                      ),

                      onPressed:
                          () async {

                        await ApiService
                            .deleteUser(

                          user["id"],
                        );

                        loadUsers();
                      },
                    ),
                  ),
                );
              },
            ),
    );
  }
}