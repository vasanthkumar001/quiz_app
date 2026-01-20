import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:quiz_app/core/enums/user_role.dart';
import 'package:quiz_app/core/utils/constants/app_shades.dart';
import 'package:quiz_app/features/auth/presentation/widgets/role_card.dart';

import 'login_page.dart';

class AppEntryPage extends StatelessWidget {
  const AppEntryPage({super.key});

  void _navigateToLogin(BuildContext context, UserRole type, IconData icon) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => LoginPage(userType: type, icon: icon),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.people_alt_rounded, size: 60.w, color: AppShades.blue),
            const SizedBox(height: 16),
            const Text(
              'Select User Type',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 32),

            /// Admin Card
            RoleCard(
              title: 'Admin',
              icon: Icons.admin_panel_settings,
              onTap: () => _navigateToLogin(
                context,
                UserRole.admin,
                Icons.admin_panel_settings,
              ),
            ),

            const SizedBox(height: 16),

            /// User Card
            RoleCard(
              title: 'User',
              icon: Icons.person,
              onTap: () =>
                  _navigateToLogin(context, UserRole.user, Icons.person),
            ),
          ],
        ),
      ),
    );
  }
}
