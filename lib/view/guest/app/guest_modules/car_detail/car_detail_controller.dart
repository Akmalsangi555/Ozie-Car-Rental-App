import 'package:get/get.dart';
import 'package:ozie_solution_ui/app/routes/app_routes.dart';
import '../../../../../data/models/car_model.dart';
import '../../../../../data/models/review_model.dart';

class CarDetailController extends GetxController {
  late CarModel car;
  final isWishlisted = false.obs;

  List<ReviewModel> get reviews => MockReviews.all.take(2).toList();

  @override
  void onInit() {
    super.onInit();
    car = Get.arguments as CarModel;
  }

  void toggleWishlist() => isWishlisted.value = !isWishlisted.value;

  void goToReviews() => Get.toNamed(Routes.reviews);

  void bookCar() => Get.toNamed(Routes.tripPreference, arguments: car);
}
