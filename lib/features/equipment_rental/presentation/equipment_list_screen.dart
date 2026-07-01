import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../domain/equipment_provider.dart';
import '../domain/equipment_model.dart';
import 'package:go_router/go_router.dart';
import 'book_equipment_screen.dart';

class EquipmentListScreen extends ConsumerWidget {
  const EquipmentListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final equipmentAsync = ref.watch(equipmentListProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Equipment Rental'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () => context.go('/equipment/add'),
          ),
        ],
      ),
      body: equipmentAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline, size: 48, color: Colors.red),
              const SizedBox(height: 12),
              Text('Failed to load equipment: $e'),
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
            return const Center(
              child: Text(
                'No equipment listings yet.\nTap + to add one.',
                textAlign: TextAlign.center,
              ),
            );
          }
          return RefreshIndicator(
            onRefresh: () async => ref.refresh(equipmentListProvider),
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: equipmentList.length,
              itemBuilder: (context, index) {
                return EquipmentCard(equipment: equipmentList[index]);
              },
            ),
          );
        },
      ),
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

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => BookEquipmentScreen(equipment: equipment),
        ),
      ),
      child: Card(
        margin: const EdgeInsets.only(bottom: 12),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      equipment.title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.green.shade100,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      equipment.category.toUpperCase(),
                      style: TextStyle(
                        fontSize: 11,
                        color: Colors.green.shade800,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
              if (equipment.description != null &&
                  equipment.description!.isNotEmpty &&
                  equipment.description != 'string')
                Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: Text(
                    equipment.description!,
                    style: const TextStyle(color: Colors.grey, fontSize: 13),
                  ),
                ),
              const SizedBox(height: 10),
              Row(
                children: [
                  const Icon(Icons.location_on, size: 14, color: Colors.grey),
                  const SizedBox(width: 4),
                  Text(
                    _locationLabel,
                    style: const TextStyle(fontSize: 13, color: Colors.grey),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  if (equipment.horsepower != null)
                    Text(
                      '${equipment.horsepower} HP',
                      style: const TextStyle(fontSize: 13),
                    ),
                  Text(
                    '₹${equipment.price.toStringAsFixed(0)} $_pricingLabel',
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: Colors.green,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
