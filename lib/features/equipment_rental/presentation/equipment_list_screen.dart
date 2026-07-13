import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_theme.dart';
import '../domain/equipment_provider.dart';
import '../domain/equipment_model.dart';
import 'book_equipment_screen.dart';

class EquipmentListScreen extends ConsumerWidget {
  const EquipmentListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final equipmentAsync = ref.watch(equipmentListProvider);

    return Scaffold(
      backgroundColor: FarmOSColors.cream,
      appBar: AppBar(
        title: const Text('Equipment Rental'),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(3),
          child: Container(height: 3, color: FarmOSColors.amber),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.add_circle_outline, color: Colors.white),
            onPressed: () => context.push('/equipment/add'),
          ),
        ],
      ),
      body: equipmentAsync.when(
        loading: () => const Center(
          child: CircularProgressIndicator(color: FarmOSColors.midGreen),
        ),
        error: (e, _) => Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.cloud_off, size: 48, color: FarmOSColors.grey),
              const SizedBox(height: 12),
              const Text('Could not load equipment.'),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: () => ref.refresh(equipmentListProvider),
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
        data: (equipmentList) {
          if (equipmentList.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('🚜', style: TextStyle(fontSize: 48)),
                  const SizedBox(height: 16),
                  const Text(
                    'No equipment listed yet.',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: FarmOSColors.nearBlack,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Be the first to list your equipment.',
                    style: TextStyle(color: FarmOSColors.grey),
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton.icon(
                    onPressed: () => context.push('/equipment/add'),
                    icon: const Icon(Icons.add),
                    label: const Text('List Equipment'),
                  ),
                ],
              ),
            );
          }
          return RefreshIndicator(
            color: FarmOSColors.midGreen,
            onRefresh: () async => ref.refresh(equipmentListProvider),
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: equipmentList.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: EquipmentCard(equipment: equipmentList[index]),
                );
              },
            ),
          );
        },
      ),
      bottomNavigationBar: _BottomNav(currentIndex: 1),
    );
  }
}

class EquipmentCard extends StatelessWidget {
  final EquipmentModel equipment;
  const EquipmentCard({super.key, required this.equipment});

  String get _pricingLabel {
    switch (equipment.pricingUnit) {
      case 'per_day':
        return '/ day';
      case 'per_hour':
        return '/ hour';
      case 'per_acre':
        return '/ acre';
      default:
        return '';
    }
  }

  String get _locationLabel {
    final parts = [
      equipment.village,
      equipment.taluka,
      equipment.district,
    ].where((e) => e != null && e.isNotEmpty && e != 'string').toList();
    return parts.isEmpty ? 'Location not set' : parts.join(', ');
  }

  IconData get _categoryIcon {
    switch (equipment.category) {
      case 'tractor':
        return Icons.agriculture;
      case 'harvester':
        return Icons.cut;
      case 'sprayer':
        return Icons.water;
      default:
        return Icons.construction;
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => BookEquipmentScreen(equipment: equipment),
        ),
      ),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: FarmOSColors.lightGrey),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          children: [
            // Colored header strip
            Container(
              height: 4,
              decoration: const BoxDecoration(
                color: FarmOSColors.midGreen,
                borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: FarmOSColors.deepGreen.withValues(alpha: 0.08),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Icon(
                          _categoryIcon,
                          color: FarmOSColors.deepGreen,
                          size: 22,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              equipment.title,
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                                color: FarmOSColors.nearBlack,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: FarmOSColors.paleGreen,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                equipment.category.toUpperCase(),
                                style: const TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w700,
                                  color: FarmOSColors.deepGreen,
                                  letterSpacing: 0.5,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  if (equipment.description != null &&
                      equipment.description!.isNotEmpty &&
                      equipment.description != 'string')
                    Padding(
                      padding: const EdgeInsets.only(top: 10),
                      child: Text(
                        equipment.description!,
                        style: const TextStyle(
                          color: FarmOSColors.grey,
                          fontSize: 13,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  const SizedBox(height: 12),
                  const Divider(height: 1, color: FarmOSColors.lightGrey),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          const Icon(
                            Icons.location_on_outlined,
                            size: 14,
                            color: FarmOSColors.grey,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            _locationLabel,
                            style: const TextStyle(
                              fontSize: 12,
                              color: FarmOSColors.grey,
                            ),
                          ),
                          if (equipment.horsepower != null) ...[
                            const SizedBox(width: 12),
                            const Icon(
                              Icons.speed_outlined,
                              size: 14,
                              color: FarmOSColors.grey,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              '${equipment.horsepower} HP',
                              style: const TextStyle(
                                fontSize: 12,
                                color: FarmOSColors.grey,
                              ),
                            ),
                          ],
                        ],
                      ),
                      Text(
                        '₹${equipment.price.toStringAsFixed(0)} $_pricingLabel',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                          color: FarmOSColors.deepGreen,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BottomNav extends StatelessWidget {
  final int currentIndex;
  const _BottomNav({required this.currentIndex});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 16,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: BottomNavigationBar(
        currentIndex: currentIndex,
        backgroundColor: Colors.white,
        elevation: 0,
        onTap: (index) {
          switch (index) {
            case 0:
              context.go('/home');
              break;
            case 1:
              context.go('/equipment');
              break;
            case 2:
              context.go('/weather');
              break;
          }
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.agriculture_outlined),
            activeIcon: Icon(Icons.agriculture),
            label: 'Equipment',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.wb_sunny_outlined),
            activeIcon: Icon(Icons.wb_sunny),
            label: 'Weather',
          ),
        ],
      ),
    );
  }
}
