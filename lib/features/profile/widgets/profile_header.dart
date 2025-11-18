import 'package:flutter/material.dart';

class ProfileHeader extends StatelessWidget {
  final bool isWeb;

  const ProfileHeader({
    super.key,
    this.isWeb = false,
  });

  @override
  Widget build(BuildContext context) {
    final avatarSize = isWeb ? 120.0 : 100.0;
    final nameSize = isWeb ? 32.0 : 24.0;
    final emailSize = isWeb ? 16.0 : 14.0;

    return Column(
      children: [
        // Avatar
        Container(
          width: avatarSize,
          height: avatarSize,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.white.withOpacity(0.2),
            border: Border.all(
              color: Colors.white,
              width: 4,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.2),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: ClipOval(
            child: Icon(
              Icons.person_rounded,
              color: Colors.white,
              size: avatarSize * 0.5,
            ),
          ),
        ),

        SizedBox(height: isWeb ? 20 : 16),

        // Name
        Text(
          'Saravanan',
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: nameSize,
              ),
        ),

        const SizedBox(height: 4),

        // Email
        Text(
          'saravanan@example.com',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Colors.white.withOpacity(0.9),
                fontSize: emailSize,
              ),
        ),

        if (isWeb) const SizedBox(height: 16),

        if (isWeb)
          // Edit Button (Web only)
          OutlinedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.edit_rounded, size: 18),
            label: const Text('Edit Profile'),
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.white,
              side: const BorderSide(color: Colors.white, width: 2),
              padding: const EdgeInsets.symmetric(
                horizontal: 24,
                vertical: 12,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
      ],
    );
  }
}
