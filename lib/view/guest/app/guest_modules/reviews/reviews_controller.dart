import 'package:get/get.dart';
import '../../../../../data/models/review_model.dart';
class ReviewsController extends GetxController {
  List<ReviewModel> get reviews => MockReviews.all;
}
