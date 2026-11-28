import 'package:diamond_club/config/app_colors.dart';
import 'package:diamond_club/config/imagesUrl.dart';
import 'package:diamond_club/feature/homepage/controller/home_screen_controller.dart';
import 'package:diamond_club/routes/routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.isRegistered<HomeController>()
        ? Get.find<HomeController>()
        : Get.put(HomeController());

    return ColoredBox(
      color: Color(0xFFF9FAFB),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(context, controller),
            Transform.translate(
              offset: const Offset(0, -40),
              child: Container(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 120),
                decoration: const BoxDecoration(
                  color: Color(0xFFF9FAFB),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(28),
                    topRight: Radius.circular(28),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 18),
                    _buildMyPoolCard(controller),
                    const SizedBox(height: 12),
                    _buildMaintenanceSection(controller),
                    const SizedBox(height: 12),
                    _buildBalanceSection(controller),
                    const SizedBox(height: 12),
                    _buildRecentActivitySection(controller),
                    const SizedBox(height: 12),
                    _buildQuickActionsSection(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ─── Header ───────────────────────────────────────────────────
  Widget _buildHeader(BuildContext context, HomeController controller) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(
        16,
        MediaQuery.of(context).padding.top + 16,
        16,
        54,
      ),
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(ImagesLink.logo),
          fit: BoxFit.cover,
          alignment: Alignment.topCenter,
        ),
      ),
      child: Obx(() => Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              image: DecorationImage(
                image: NetworkImage(
                  'https://randomuser.me/api/portraits/women/44.jpg',
                ),
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(width: 6),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Tuesday, 17 May',
                  style: GoogleFonts.onest(
                    fontSize: 12,
                    color: Colors.white,
                  ),
                ),
                Text(
                  'Morning, ${controller.userName.value}',
                  style: GoogleFonts.onest(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
          Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: IconButton(
                  padding: EdgeInsets.zero,
                  icon: SvgPicture.asset(ImagesLink.logo),
                  onPressed: () {
                    //Get.toNamed(AppRoutes.NOTIFICATION_SETTINGS);
                  },
                ),
              ),
              Positioned(
                top: 1,
                right: 2,
                child: Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                    color: Colors.red,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ],
          ),
        ],
      )),
    );
  }

  // ─── My Pool + Water Condition ─────────────────────────────────
  Widget _buildMyPoolCard(HomeController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // My Pool header — card er baire
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'My Pool',
              style: GoogleFonts.onest(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: AppColors.primary,
              ),
            ),
            GestureDetector(
              onTap: () {
                // TODO: Add pool flow navigate hobe
              },
              child: Text(
                '+ Add Pool',
                style: GoogleFonts.onest(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppColors.primary,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),

        // Bordered card — shudhu image + water condition
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: const Color(0xFFE5E7EB)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Pool image
              GestureDetector(
                onTap: () {
                  Get.toNamed(AppRoutes.NAVIGATIONBAR);
                },
                child: Obx(() => ClipRRect(
                  borderRadius: BorderRadius.circular(7),
                  child: Stack(
                    children: [
                      Image.network(
                        'https://images.unsplash.com/photo-1600585154340-be6161a56a0c?w=800',
                        height: 200,
                        width: double.infinity,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => Container(
                          height: 160,
                          color: const Color(0xFFE5E7EB),
                        ),
                      ),
                      Positioned(
                        left: 0,
                        right: 0,
                        bottom: 0,
                        child: Container(
                          padding: const EdgeInsets.fromLTRB(12, 24, 14, 8),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.transparent,
                                Colors.black.withOpacity(0.65),
                              ],
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                controller.poolName.value,
                                style: GoogleFonts.onest(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white,
                                ),
                              ),
                              Text(
                                controller.poolAddress.value,
                                style: GoogleFonts.onest(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.white70,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                )),
              ),

              const SizedBox(height: 12),

              // Water Condition header
              Text(
                'Water Condition',
                style: GoogleFonts.onest(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: AppColors.primary,
                ),
              ),
              const SizedBox(height: 8),

              // Stats row with vertical dividers
              Obx(() => IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Expanded(
                      child: _buildWaterStat('${controller.ph.value}', null, 'pH'),
                    ),
                    _buildStatDivider(),
                    Expanded(
                      child: _buildWaterStat(
                          '${controller.chlorine.value}', 'mg/L', 'Chlorine'),
                    ),
                    _buildStatDivider(),
                    Expanded(
                      child: _buildWaterStat(
                          '${controller.alkalinity.value}', 'ppm', 'Alkalinity'),
                    ),
                    _buildStatDivider(),
                    Expanded(
                      child: _buildWaterStat(
                          '${controller.temperature.value.toStringAsFixed(0)}°C',
                          null,
                          'Temperature'),
                    ),
                  ],
                ),
              )),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildStatDivider() {
    return Container(
      width: 1,
      margin: const EdgeInsets.symmetric(horizontal: 4),
      color: const Color(0xFFE5E7EB),
    );
  }

  Widget _buildWaterStat(String value, String? unit, String label) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              value,
              style: GoogleFonts.onest(
                fontSize: 22,
                fontWeight: FontWeight.w700,
                color: const Color(0xFF1B1C1C),
              ),
            ),
            if (unit != null)
              Padding(
                padding: const EdgeInsets.only(left: 2, top: 8),
                child: Text(
                  unit,
                  style: GoogleFonts.onest(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: const Color(0xFF313233),
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 2),
        Text(
          label,
          textAlign: TextAlign.center,
          style: GoogleFonts.onest(
            fontSize: 11,
            fontWeight: FontWeight.w500,
            color: const Color(0xFF5E6062),
          ),
        ),
      ],
    );
  }

  // ─── Scheduled Maintenance ────────────────────────────────────
  Widget _buildMaintenanceSection(HomeController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Scheduled Maintenance',
          style: GoogleFonts.onest(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: AppColors.primary,
          ),
        ),
        const SizedBox(height: 4),
        Obx(() => Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: const Color(0xFFE5E7EB)),
          ),
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF21B8E0), Color(0xFF1668D6)],
                  ),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      controller.maintenanceMonth.value,
                      style: GoogleFonts.onest(
                        fontSize: 9,
                        color: Color(0xFFEEF8FF),
                      ),
                    ),
                    Text(
                      controller.maintenanceDate.value,
                      style: GoogleFonts.onest(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      controller.maintenanceTime.value,
                      style: GoogleFonts.onest(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFF1B1C1C),
                      ),
                    ),
                    const SizedBox(height: 2),
                    Row(
                      children: [
                        const Icon(Icons.person_outline,
                            size: 14, color: Color(0xFF9CA3AF)),
                        const SizedBox(width: 4),
                        Text(
                          controller.maintenanceTechnician.value,
                          style: GoogleFonts.onest(
                            fontSize: 12,
                            color: const Color(0xFF5E6062),
                            fontWeight: FontWeight.w500
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        )),
      ],
    );
  }

  // ─── Balance ──────────────────────────────────────────────────
  Widget _buildBalanceSection(HomeController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Balance',
          style: GoogleFonts.onest(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: AppColors.primary,
          ),
        ),
        const SizedBox(height: 4),
        Obx(() => Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: const Color(0xFFE5E7EB)),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '€${controller.balanceDue.value.toStringAsFixed(2)}',
                    style: GoogleFonts.onest(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFF1B1C1C),
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'Due ${controller.balanceDueDate.value}',
                    style: GoogleFonts.onest(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: const Color(0xFF5E6062),
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: 40,
                child: ElevatedButton(
                  onPressed: () {
                    // TODO: Pay now flow navigate hobe
                  },
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.zero,
                    backgroundColor: Colors.transparent,
                    shadowColor: Colors.transparent,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: Ink(
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF21B8E0), Color(0xFF1668D6)],
                      ),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 18),
                      alignment: Alignment.center,
                      child: Text(
                        'Pay Now',
                        style: GoogleFonts.onest(
                          color: Colors.white,
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        )),
      ],
    );
  }

// ─── Recent Activity ──────────────────────────────────────────
  Widget _buildRecentActivitySection(HomeController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Recent Activity',
              style: GoogleFonts.onest(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: AppColors.primary,
              ),
            ),
            GestureDetector(
              onTap: () {
                // TODO: Full activity list navigate hobe
              },
              child: Text(
                'View All',
                style: GoogleFonts.onest(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppColors.primary,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),

        // Ekta-i card, bhitore sob row
        Obx(() {
          final items = controller.recentActivity;
          return Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: const Color(0xFFE5E7EB)),
            ),
            child: Column(
              children: [
                for (int i = 0; i < items.length; i++) ...[
                  _buildActivityRow(items[i]),
                  if (i != items.length - 1)
                    const Divider(
                      height: 1,
                      thickness: 1,
                      color: Color(0xFFE5E7EB),
                    ),
                ],
              ],
            ),
          );
        }),
      ],
    );
  }

  Widget _buildActivityRow(Map<String, String> activity) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Date
            SizedBox(
              width: 56,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    activity['day']!,
                    style: GoogleFonts.onest(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFF1B1C1C),
                    ),
                  ),
                  Text(
                    activity['month']!,
                    style: GoogleFonts.onest(
                      fontSize: 12,
                      color: const Color(0xFF5E6062),
                    ),
                  ),
                ],
              ),
            ),

            // Vertical divider
            Container(
              width: 1,
              margin: const EdgeInsets.symmetric(horizontal: 12),
              color: const Color(0xFFE5E7EB),
            ),

            // Title + subtitle
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    activity['title']!,
                    style: GoogleFonts.onest(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFF1B1C1C),
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    activity['subtitle']!,
                    style: GoogleFonts.onest(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: const Color(0xFF5E6062),
                    ),
                  ),
                ],
              ),
            ),

            const Icon(Icons.chevron_right, color: Color(0xFF1B1C1C), size: 20),
          ],
        ),
      ),
    );
  }

  // ─── Quick Actions ────────────────────────────────────────────
  Widget _buildQuickActionsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Quick Actions',
          style: GoogleFonts.onest(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: AppColors.primary,
          ),
        ),
        const SizedBox(height: 4),
        GridView.count(
          padding: EdgeInsets.zero,
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 1.5,
          children: [
            _buildQuickAction(
              icon: Icons.build_outlined,
              label: 'Request Service',
              onTap: () {
                // Get.put(ServiceRequestController(), permanent: false);
                // Get.bottomSheet(
                //   const NewServiceRequestSheet(),
                //   isScrollControlled: true,
                // );
              },
            ),
            _buildQuickAction(
              icon: Icons.receipt_long_outlined,
              label: 'Quotes',
              onTap: () {},
            ),
            _buildQuickAction(
              icon: Icons.description_outlined,
              label: 'Documents',
              onTap: () => Get.toNamed(AppRoutes.NAVIGATIONBAR),
            ),
            _buildQuickAction(
              icon: Icons.assignment_outlined,
              label: 'My Request',
              onTap: () {
                Get.toNamed(AppRoutes.NAVIGATIONBAR);
              },
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildQuickAction({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: const Color(0xFFE5E7EB)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Icon(icon, color: AppColors.primary, size: 24),
            Text(
              label,
              style: GoogleFonts.onest(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: const Color(0xFF1B1C1C),
              ),
            ),
          ],
        ),
      ),
    );
  }
}