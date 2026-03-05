import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
        actions: [
          IconButton(
            onPressed: () async => FirebaseAuth.instance.signOut(),
            icon: const Icon(Icons.logout),
            tooltip: 'Выйти',
          ),
        ],
      ),
      body: Center(
        child: user == null
            ? const Text('Нет пользователя (неожиданно)')
            : Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (user.photoURL != null)
                    CircleAvatar(
                      radius: 36,
                      backgroundImage: NetworkImage(user.photoURL!),
                    )
                  else
                    const CircleAvatar(radius: 36, child: Icon(Icons.person)),
                  const SizedBox(height: 12),
                  Text('Email: ${user.email ?? '-'}'),
                  Text('Имя: ${user.displayName ?? '-'}'),
                  Text('UID: ${user.uid}'),
                ],
              ),
      ),
    );
  }
}