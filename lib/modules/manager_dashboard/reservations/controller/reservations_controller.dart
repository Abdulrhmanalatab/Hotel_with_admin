import 'package:get/get.dart';
import '../models/reservation_model.dart';

class ReservationsController extends GetxController {
  final RxList<ReservationModel> reservations = <ReservationModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    _loadReservations();
  }

  void _loadReservations() {
    reservations.assignAll([
      ReservationModel(
        id: '1',
        guestName: 'أحمد علي',
        room: 'ديلوكس 101',
        status: 'confirmed',
        checkInDate: '20 يناير',
        checkOutDate: '22 يناير',
        paymentStatus: 'paid',
      ),
      ReservationModel(
        id: '2',
        guestName: 'سارة عمر',
        room: 'سوييت 203',
        status: 'pending',
        checkInDate: '30 يناير',
        checkOutDate: '2 فبراير',
        paymentStatus: 'unpaid',
      ),
      ReservationModel(
        id: '3',
        guestName: 'جون هـ.',
        room: 'ديلوكس 105',
        status: 'cancelled',
        checkInDate: '3 فبراير',
        checkOutDate: '5 فبراير',
        paymentStatus: 'refundable',
      ),
    ]);
  }

  void addNewReservation() {
    Get.toNamed('/manager/reservations/add');
  }

  void viewReservationDetails(String reservationId) {
    Get.toNamed('/manager/reservation-details/$reservationId');
  }

  void editReservation(String reservationId) {
    Get.toNamed('/manager/reservations/edit/$reservationId');
  }
}