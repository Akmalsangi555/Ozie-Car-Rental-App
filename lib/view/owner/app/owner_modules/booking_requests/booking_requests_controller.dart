import 'package:get/get.dart';

class BookingRequestsController extends GetxController {
  var selectedTab = 0.obs;
  final tabs = ['All', 'Pending', 'Accepted'];

  void selectTab(int index) {
    selectedTab.value = index;
  }

  void acceptRequest(String id) {
    Get.snackbar('Success', 'Request accepted', snackPosition: SnackPosition.TOP);
  }

  void declineRequest(String id) {
    Get.snackbar('Success', 'Request declined', snackPosition: SnackPosition.TOP);
  }
}
