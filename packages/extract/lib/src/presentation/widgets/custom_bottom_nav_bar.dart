import 'package:core_ui/src/themes/app_colors.dart';
import 'package:flutter/material.dart';

class CustomBottomNavBar extends StatelessWidget {
  const CustomBottomNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      alignment: Alignment.center,
      children: [
        // Main white bar with shadow
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(40),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: ClipPath(
            clipper: const _SmoothNavBarClipper(),
            child: Container(
              color: AppColors.cardBackground,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _NavBarItem(
                    icon: Icons.home_filled,
                    isSelected: true,
                    onTap: () {},
                  ),
                  _NavBarItem(
                    icon: Icons.calendar_today_outlined,
                    isSelected: false,
                    onTap: () {},
                  ),
                  // Empty space in the middle for the FAB
                  const SizedBox(width: 48),
                  _NavBarItem(
                    icon: Icons.pie_chart_outline,
                    isSelected: false,
                    onTap: () {},
                  ),
                  _NavBarItem(
                    icon: Icons.person_outline,
                    isSelected: false,
                    onTap: () {},
                  ),
                ],
              ),
            ),
          ),
        ),

        // Expandable Floating Action Button
        const Positioned(
          top: -28, // Centered perfectly on the top edge
          child: _ExpandableActionBtn(),
        ),
      ],
    );
  }
}

class _ExpandableActionBtn extends StatefulWidget {
  const _ExpandableActionBtn();

  @override
  State<_ExpandableActionBtn> createState() => _ExpandableActionBtnState();
}

class _ExpandableActionBtnState extends State<_ExpandableActionBtn>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _rotationAnimation;
  bool _isOpen = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      value: 0.0,
      duration: const Duration(milliseconds: 250),
      vsync: this,
    );
    _rotationAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
      reverseCurve: Curves.easeIn,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _toggle() {
    setState(() {
      _isOpen = !_isOpen;
      if (_isOpen) {
        _controller.forward();
      } else {
        _controller.reverse();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return TapRegion(
      onTapOutside: (event) {
        if (_isOpen) _toggle();
      },
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.bottomCenter,
        children: [
          // Sub-button 2 (Top) - PDF
          _buildSubButton(
            icon: Icons.picture_as_pdf_outlined,
            label: "PDF",
            index: 2,
            bottomOffset: 120,
          ),
          // Sub-button 1 (Middle) - Camera
          _buildSubButton(
            icon: Icons.camera_alt_outlined,
            label: "Camera",
            index: 1,
            bottomOffset: 64,
          ),
          // Main Button
          GestureDetector(
            onTap: _toggle,
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: const BoxDecoration(
                color: AppColors.textPrimary, // Matches existing
                shape: BoxShape.circle,
              ),
              child: RotationTransition(
                turns: Tween(begin: 0.0, end: 0.125).animate(_rotationAnimation), // 45 degree rotation
                child: const Icon(Icons.add, color: Colors.white, size: 24),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSubButton({
    required IconData icon,
    required String label,
    required int index,
    required double bottomOffset,
  }) {
    // Staggered animation: index 1 starts at 0.0, index 2 starts at 0.2
    final animation = CurvedAnimation(
      parent: _controller,
      curve: Interval(
        (index - 1) * 0.2, 1.0,
        curve: Curves.easeOutBack,
      ),
      reverseCurve: Interval(
        (index - 1) * 0.2, 1.0,
        curve: Curves.easeIn,
      ),
    );

    return AnimatedBuilder(
      animation: animation,
      builder: (context, child) {
        return Positioned(
          bottom: animation.value * bottomOffset,
          child: Opacity(
            opacity: animation.value.clamp(0.0, 1.0),
            child: Transform.scale(
              scale: animation.value.clamp(0.0, 1.2), // clamp to prevent excessive bounce scale
              child: child,
            ),
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: AppColors.cardBackground,
          borderRadius: BorderRadius.circular(30),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: AppColors.primary, size: 20),
            const SizedBox(width: 8),
            Text(
              label,
              style: const TextStyle(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _NavBarItem extends StatelessWidget {
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;

  const _NavBarItem({
    required this.icon,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : Colors.transparent,
          shape: BoxShape.circle,
        ),
        child: Icon(
          icon,
          color: isSelected ? Colors.white : AppColors.textSecondary,
          size: 24,
        ),
      ),
    );
  }
}

class _SmoothNavBarClipper extends CustomClipper<Path> {
  const _SmoothNavBarClipper();

  @override
  Path getClip(Size size) {
    final hostRect = Rect.fromLTWH(0, 0, size.width, size.height);

    // Titik pusat lengkungan ada di tengah atas
    // Ukuran guestRect (72) memberikan jarak (gap) 8px di sekeliling tombol (56px)
    final guestRect = Rect.fromCenter(
      center: Offset(size.width / 2, 0),
      width: 72,
      height: 72,
    );

    // LANGKAH 1: Dapatkan path kotak dengan potongan notch *mulus* dari Flutter
    final notchedPath = const CircularNotchedRectangle().getOuterPath(
      hostRect,
      guestRect,
    );

    // LANGKAH 2: Dapatkan path kotak dengan ujung luar yang membulat (radius 40)
    final roundedRectPath = Path()
      ..addRRect(RRect.fromRectAndRadius(hostRect, const Radius.circular(40)));

    // LANGKAH 3: Trik Ajaib! Gabungkan keduanya dengan operasi 'Intersect' (Irisan).
    // Hasilnya: Ujung luar tetap membulat 40px, dan potongan tengah memiliki S-Curve mulus.
    return Path.combine(PathOperation.intersect, notchedPath, roundedRectPath);
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}
