import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/equipment_api.dart';
import 'equipment_model.dart';

final equipmentApiProvider = Provider<EquipmentApi>((ref) => EquipmentApi());

final equipmentListProvider = FutureProvider<List<EquipmentModel>>((ref) async {
  final api = ref.read(equipmentApiProvider);

  try {
    return await api.listEquipment();
  } catch (e, stack) {
    print("========== EQUIPMENT ERROR ==========");
    print(e);
    print(stack);
    rethrow;
  }
});
