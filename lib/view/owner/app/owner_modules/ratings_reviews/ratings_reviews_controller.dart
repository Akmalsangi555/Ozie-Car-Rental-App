import 'package:get/get.dart';

class RatingsReviewsController extends GetxController {

  final overallRating = 4.8.obs;
  final totalReviews = 86.obs;

  final breakdown = <String, double>{
    'Cleanliness': 4.9,
    'Communication': 4.8,
    'Check-in Experience': 4.8,
    'Accuracy': 4.8,
    'Value': 4.6,
  }.obs;

  final reviews = <ReviewModel>[
    const ReviewModel(
      reviewerName: 'Emily Carter',
      date: 'May 2025',
      rating: 5,
      comment: '"The check-in process was very smooth and the place looked exactly like the photos. The host was extremely responsive and helpful."',
    ),
    const ReviewModel(
      reviewerName: 'Emily Carter',
      date: 'May 2025',
      rating: 5,
      comment: '"The check-in process was very smooth and the place looked exactly like the photos. The host was extremely responsive and helpful."',
    ),
  ].obs;

  void onReply(ReviewModel review) {}
  void onReport(ReviewModel review) {}

  // var overallRating = 4.8.obs;
  // var totalReviews = 24.obs;
  //
  // var breakdown = {
  //   'Cleanliness': 4.8,
  //   'Communication': 5.0,
  //   'Check-in Experience': 4.9,
  //   'Accuracy': 4.7,
  // }.obs;
}

class ReviewModel {
  final String reviewerName;
  final String date;
  final double rating;
  final String comment;

  const ReviewModel({
    required this.reviewerName,
    required this.date,
    required this.rating,
    required this.comment,
  });
}