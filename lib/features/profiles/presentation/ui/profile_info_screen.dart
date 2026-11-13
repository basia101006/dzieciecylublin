import 'package:flutter/material.dart';

import 'widgets/profile_surface.dart';

class ProfileInfoScreen extends StatelessWidget {
  const ProfileInfoScreen({super.key, required this.title, required this.body});

  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    return ProfileContentScaffold(
      title: title,
      children: [
        ProfileCard(
          child: Text(
            body,
            style: const TextStyle(
              color: Colors.black87,
              fontSize: 15,
              height: 1.55,
            ),
          ),
        ),
      ],
    );
  }
}
