import 'package:get/get.dart';
import '../models/transaction_model.dart';

class FinancialController extends GetxController {
  final RxString pendingAmount = '12,900\$'.obs;
  final RxString completedAmount = '54,000\$'.obs;
  
  final RxList<TransactionModel> transactions = <TransactionModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    _loadTransactions();
  }

  void _loadTransactions() {
    transactions.assignAll(TransactionModel.mockTransactions);
  }
}