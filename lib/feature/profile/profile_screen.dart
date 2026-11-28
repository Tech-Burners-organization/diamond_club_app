import 'package:diamond_club/config/app_text.dart';
import 'package:diamond_club/config/dc_colors.dart';
import 'package:diamond_club/feature/profile/profile_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

class ProfileScreen extends GetView<ProfileController> {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final menu = controller.menu;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 48, 20, 24),
            child: Column(
              children: [
                Text(
                  'Hello There!',
                  textAlign: TextAlign.center,
                  style: AppText.serif(
                    size: 32,
                    weight: FontWeight.w700,
                    color: DcColors.textDark,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Sign in to access your personalized luxury\nexperience.',
                  textAlign: TextAlign.center,
                  style: AppText.sans(
                    size: 16,
                    color: DcColors.textGrey,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    onPressed: controller.onSignIn,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: DcColors.primary,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: const StadiumBorder(),
                    ),
                    child: Text(
                      'Sign In',
                      style: AppText.sans(
                        size: 14,
                        weight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                Container(
                  decoration: BoxDecoration(
                    color: DcColors.surface,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    children: [
                      for (int i = 0; i < menu.length; i++) ...[
                        ListTile(
                          onTap: menu[i].onTap,
                          leading: SvgPicture.asset(
                            menu[i].icon,
                            width: 20,
                            height: 20,
                          ),
                          title: Text(
                            menu[i].title,
                            style: AppText.sans(
                              size: 16,
                              weight: FontWeight.w500,
                              color: DcColors.textDark,
                            ),
                          ),
                          trailing: const Icon(
                            Icons.chevron_right,
                            color: DcColors.textGrey,
                            size: 20,
                          ),
                        ),
                        if (i != menu.length - 1)
                          const Divider(
                            height: 1,
                            indent: 16,
                            endIndent: 16,
                            color: DcColors.divider,
                          ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}