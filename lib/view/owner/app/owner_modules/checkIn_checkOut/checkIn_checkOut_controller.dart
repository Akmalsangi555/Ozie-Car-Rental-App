
import 'dart:io';
import 'package:get/get.dart';
import 'package:ozie_solution_ui/app/routes/app_routes.dart';

class CheckinCheckoutController extends GetxController {
  // Check-In Details

  final fuelLevel = 'Half Tank'.obs;
  final odometer = '29,120 km'.obs;
  final guestNotes = 'Returned on time and in good condition.'.obs;
  final checkInFuelLevel = 'Full Tank'.obs;
  final checkInOdometer = '28,763km'.obs;
  final checkInFrontView = Rx<File?>(null);
  final checkInBackView = Rx<File?>(null);
  final checkInFrontInterior = Rx<File?>(null);
  final checkInBackInterior = Rx<File?>(null);
  final ownerNotes = 'Car delivered clean and in excellent condition'.obs;

  // Check-Out Details
  final checkOutFuelLevel = 'Half Tank'.obs;
  final checkOutOdometer = '28,110 km'.obs;
  final checkOutFrontView = Rx<File?>(null);
  final checkOutBackView = Rx<File?>(null);
  final checkOutFrontInterior = Rx<File?>(null);
  final checkOutBackInterior = Rx<File?>(null);
  final renterNotes = 'Returned on time and in good condition.'.obs;

  // Report an Issue
  final issueVehicleDamage = false.obs;
  final issueSmoking = false.obs;
  final issueLateReturn = false.obs;
  final issueExcessiveDirt = false.obs;
  final issueNotes = ''.obs;

  // Trip Review
  final guestRating = 4.0.obs;
  final reviewText = ''.obs;

  void setGuestRating(double rating) => guestRating.value = rating;

  void submitTripReview() {
    Get.toNamed(Routes.ownerNavigationBar);
  }

  void skipForNow() => Get.back();
}
