import 'package:get/get.dart';

class RatingsReviewsController extends GetxController {
  var overallRating = 4.8.obs;
  var totalReviews = 24.obs;

  var breakdown = {
    'Cleanliness': 4.8,
    'Communication': 5.0,
    'Check-in Experience': 4.9,
    'Accuracy': 4.7,
  }.obs;
}
