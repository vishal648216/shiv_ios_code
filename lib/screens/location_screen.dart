import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';
import '../widgets/fake_map.dart';
import 'main_shell.dart';

class SavedPlace {
  final String title, address;
  final IconData icon;
  const SavedPlace(this.title, this.address, this.icon);
}

class LocationScreen extends StatefulWidget {
  const LocationScreen({super.key});

  @override
  State<LocationScreen> createState() => _LocationScreenState();
}

class _LocationScreenState extends State<LocationScreen> {
  int _selected = 0;

  static const _places = [
    SavedPlace(
      'Home — Kudasan',
      'Flat 402, Tower B, Kudasan, Gandhinagar 382421',
      Icons.home_rounded,
    ),
    SavedPlace(
      'Office — Infocity',
      'Tower 2, Infocity IT Park, Gandhinagar 382007',
      Icons.business_rounded,
    ),
    SavedPlace(
      'Sector 21',
      'Sector 21, Gandhinagar, Gujarat 382021',
      Icons.apartment_rounded,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Set Delivery Location'),
        leading: const CircleBackButton(),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 6, 20, 24),
        children: [
          Text(
            'Enter your address, detect GPS, or refine your exact drop pin',
            style: AppText.muted(size: 14),
          ),
          const SizedBox(height: 16),
          const SearchBox(hint: 'Search Kudasan, Infocity, Sector 21 or PIN…'),
          const SizedBox(height: 16),
          const FakeMap(height: 250),
          const SizedBox(height: 8),
          Text(
            'Tap on the map or drag the pin to refine your drop-off',
            textAlign: TextAlign.center,
            style: AppText.muted(size: 12.5),
          ),
          const SizedBox(height: 16),
          Material(
            color: Colors.white,
            borderRadius: BorderRadius.circular(AppRadius.md),
            child: InkWell(
              borderRadius: BorderRadius.circular(AppRadius.md),
              onTap: () => showAppSnack(
                context,
                'GPS location detected: Kudasan, Gandhinagar',
                icon: Icons.my_location_rounded,
              ),
              child: Container(
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(AppRadius.md),
                  border: Border.all(color: AppColors.border),
                  boxShadow: AppShadows.soft,
                ),
                child: Row(
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        gradient: AppGradients.primary,
                        borderRadius: BorderRadius.circular(13),
                        boxShadow: AppShadows.primary,
                      ),
                      child: const Icon(
                        Icons.my_location_rounded,
                        color: Colors.white,
                        size: 21,
                      ),
                    ),
                    const SizedBox(width: 13),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Use my current location',
                            style: AppText.h3(size: 15),
                          ),
                          Text(
                            'Detect via GPS instantly',
                            style: AppText.muted(size: 12.5),
                          ),
                        ],
                      ),
                    ),
                    const Icon(
                      Icons.arrow_forward_ios_rounded,
                      size: 15,
                      color: AppColors.faint,
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 20),
          const SectionHeader(title: 'Saved addresses'),
          const SizedBox(height: 12),
          ...List.generate(_places.length, (i) {
            final p = _places[i];
            final sel = i == _selected;
            return GestureDetector(
              onTap: () => setState(() => _selected = i),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                margin: const EdgeInsets.only(bottom: 10),
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: sel ? AppColors.cream : Colors.white,
                  borderRadius: BorderRadius.circular(AppRadius.md),
                  border: Border.all(
                    color: sel ? AppColors.primary : AppColors.border,
                    width: sel ? 1.8 : 1.2,
                  ),
                  boxShadow: AppShadows.soft,
                ),
                child: Row(
                  children: [
                    Icon(
                      p.icon,
                      color: sel ? AppColors.primary : AppColors.muted,
                      size: 23,
                    ),
                    const SizedBox(width: 13),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(p.title, style: AppText.h3()),
                          Text(p.address, style: AppText.muted(size: 12.5)),
                        ],
                      ),
                    ),
                    Icon(
                      sel
                          ? Icons.radio_button_checked_rounded
                          : Icons.radio_button_off_rounded,
                      color: sel ? AppColors.primary : AppColors.faint,
                      size: 22,
                    ),
                  ],
                ),
              ),
            );
          }),
          const SizedBox(height: 6),
          GlossyButton(
            text: 'Confirm Delivery Location',
            icon: Icons.check_rounded,
            onTap: () {
              Navigator.of(context).pushReplacement(
                MaterialPageRoute(builder: (_) => const MainShell()),
              );
            },
          ),
          const SizedBox(height: 12),
          TextButton(
            onPressed: () => showAppSnack(
              context,
              'You can add the exact address at checkout',
              icon: Icons.info_outline_rounded,
            ),
            child: Text(
              'Add flat / landmark later',
              style: AppText.smallBold(color: AppColors.muted),
            ),
          ),
        ],
      ),
    );
  }
}
