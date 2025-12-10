import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../viewmodels/user_viewmodel.dart';

class UserListView extends StatefulWidget {
  const UserListView({super.key});
  @override
  State<UserListView> createState() => _UserListViewState();
}

class _UserListViewState extends State<UserListView> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<UserViewModel>(context, listen: false).fetchUsers();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<UserViewModel>(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Users')),
      body: provider.isLoading 
        ? const Center(child: CircularProgressIndicator()) 
        : ListView.separated(
            itemCount: provider.users.length,
            separatorBuilder: (_, __) => const Divider(),
            itemBuilder: (ctx, index) {
              final user = provider.users[index];
              return ListTile(
                leading: CircleAvatar(child: Text(user.username[0].toUpperCase())),
                title: Text(user.username),
                subtitle: Text(user.email),
                trailing: IconButton(icon: const Icon(Icons.delete, color: Colors.red), onPressed: () {
                   provider.deleteUser(user.id!);
                }),
              );
            },
          ),
       floatingActionButton: FloatingActionButton(child: const Icon(Icons.add), onPressed: (){}),
    );
  }
}
// Placeholder for User Detail/Form to save token output but structure is established
