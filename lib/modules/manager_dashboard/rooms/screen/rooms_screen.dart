import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/values/colors.dart';
import '../../../../core/values/strings.dart';
import '../../../../core/widgets/persistent_drawer.dart';
import '../controller/rooms_controller.dart';
import '../models/room_model.dart';

class RoomsScreen extends GetView<RoomsController> {
  const RoomsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return PersistentDrawer(
      userRole: 'manager',
      currentRoute: Get.currentRoute,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(25),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(),
            const SizedBox(height: 20),
            _buildRoomsTable(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'manageRoomsHalls'.tr,
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w700,
            color: AppColors.primaryColor,
          ),
        ),
        ElevatedButton.icon(
          onPressed: () => controller.addNewRoom(),
          icon: const Icon(Icons.add),
          label: Text('addRoom'.tr),
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primaryColor,
          ),
        ),
      ],
    );
  }

  Widget _buildRoomsTable() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Get.theme.cardColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 4,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Obx(() {
        return DataTable(
          columns: [
            DataColumn(label: Text('roomNumber'.tr)),
            DataColumn(label: Text('type'.tr)),
            DataColumn(label: Text('beds'.tr)),
            DataColumn(label: Text('area'.tr)),
            DataColumn(label: Text('facilities'.tr)),
            DataColumn(label: Text('price'.tr)),
            DataColumn(label: Text('actions'.tr)),
          ],
          rows: controller.rooms.map((room) {
            return DataRow(
              cells: [
                DataCell(Text(room.roomNumber)),
                DataCell(Text(room.type.tr)),
                DataCell(Text(room.beds)),
                DataCell(Text('${room.area} م²')),
                DataCell(
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 200),
                    child: Text(
                      room.facilities,
                      overflow: TextOverflow.ellipsis,
                      maxLines: 2,
                    ),
                  ),
                ),
                DataCell(Text(room.price)),
                DataCell(
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.edit, size: 20),
                        color: AppColors.primaryColor,
                        onPressed: () => controller.editRoom(room.id),
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete, size: 20),
                        color: AppColors.dangerColor,
                        onPressed: () {
                          if (room.type == 'hall') {
                            controller.deleteHall(room.id);
                          } else {
                            controller.deleteRoom(room.id);
                          }
                        },
                      ),
                    ],
                  ),
                ),
              ],
            );
          }).toList(),
        );
      }),
    );
  }
}
