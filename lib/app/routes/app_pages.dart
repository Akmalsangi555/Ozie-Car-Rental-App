import 'package:ozie_solution_ui/view/owner/app/owner_modules/checkIn_checkOut/checkIn_checkOut_binding.dart';
import 'package:ozie_solution_ui/view/owner/app/owner_modules/checkIn_checkOut/checkIn_checkOut_view.dart';

import 'app_routes.dart';
import 'routes_views.dart';
import 'package:get/get.dart';

class AppPages {
  static List<GetPage> routes() {
    return [
      GetPage(
        name: Routes.splashScreen,
        page: () => SplashView(),
        binding: BindingsBuilder(() {
          Get.put(SplashController());
        }),
        transitionDuration: const Duration(milliseconds: 250),
        transition: Transition.leftToRightWithFade,
      ),

      GetPage(
        name: Routes.getStartedScreen,
        page: () => const GetStartedView(),
        transitionDuration: const Duration(milliseconds: 250),
        transition: Transition.leftToRightWithFade,
      ),

      GetPage(
        name: Routes.roleSelectionScreen,
        page: () => const RoleSelectionView(),
        transitionDuration: const Duration(milliseconds: 250),
        transition: Transition.leftToRightWithFade,
      ),

      GetPage(
        name: Routes.guestSignupScreen,
        page: () => const GuestSignupView(),
        transitionDuration: const Duration(milliseconds: 250),
        transition: Transition.leftToRightWithFade,
      ),

      GetPage(
        name: Routes.guestLoginScreen,
        page: () => const GuestLoginView(),
        transitionDuration: const Duration(milliseconds: 250),
        transition: Transition.leftToRightWithFade,
      ),

      GetPage(
        name: Routes.verifyOTPScreen,
        page: () => const OtpVerificationScreen(),
        transitionDuration: const Duration(milliseconds: 250),
        transition: Transition.leftToRightWithFade,
      ),
      GetPage(
        name: Routes.guestProfileScreen,
        page: () => const GuestProfileScreen(),
        transitionDuration: const Duration(milliseconds: 250),
        transition: Transition.leftToRightWithFade,
      ),

      GetPage(
        name: Routes.ownerSignupScreen,
        page: () => const OwnerSignupView(),
        transitionDuration: const Duration(milliseconds: 250),
        transition: Transition.leftToRightWithFade,
      ),

      GetPage(
        name: Routes.ownerLoginScreen,
        page: () => const OwnerLoginView(),
        transitionDuration: const Duration(milliseconds: 250),
        transition: Transition.leftToRightWithFade,
      ),

      GetPage(
        name: Routes.ownerOTPVerificationScreen,
        page: () => const OtpVerificationScreen(),
        transitionDuration: const Duration(milliseconds: 250),
        transition: Transition.leftToRightWithFade,
      ),

      GetPage(
        name: Routes.ownerProfileScreen,
        page: () => const OwnerProfileScreen(),
        transitionDuration: const Duration(milliseconds: 250),
        transition: Transition.leftToRightWithFade,
      ),

      // Owner App Routes
      GetPage(
        name: Routes.ownerNavigationBar,
        page: () => const OwnerNavigationBarView(),
        binding: OwnerNavigationBinding(),
      ),
      GetPage(
        name: Routes.addEditVehicle,
        page: () => const AddEditVehicleView(),
        binding: AddEditVehicleBinding(),
      ),
      GetPage(
        name: Routes.bookingRequests,
        page: () => const BookingRequestsView(),
        binding: BookingRequestsBinding(),
      ),
      GetPage(
        name: Routes.activeTrips,
        page: () => const ActiveTripsView(),
        binding: ActiveTripsBinding(),
      ),
      GetPage(
        name: Routes.earnings,
        page: () => const EarningsView(),
        binding: EarningsBinding(),
      ),

      GetPage(
        name: Routes.checkInCheckOutPage,
        page: () => const CheckinCheckoutView(),
        binding: CheckinCheckoutBinding(),
      ),

      GetPage(
        name: Routes.ratingsReviews,
        page: () => const RatingsReviewsView(),
        binding: RatingsReviewsBinding(),
      ),

      GetPage(
        name: Routes.guestNavigationBar,
        page: () => const GuestNavigationBarView(),
        binding: GuestNavigationBarBinding(),
      ),
      GetPage(
        name: Routes.searchResult,
        page: () => const SearchResultView(),
        binding: SearchResultBinding(),
      ),
      GetPage(
        name: Routes.carDetail,
        page: () => const CarDetailView(),
        binding: CarDetailBinding(),
      ),
      GetPage(
        name: Routes.reviews,
        page: () => const ReviewsView(),
        binding: ReviewsBinding(),
      ),
      GetPage(
        name: Routes.tripPreference,
        page: () => const TripPreferenceView(),
        binding: TripPreferenceBinding(),
      ),
      GetPage(
        name: Routes.bookingConfirmation,
        page: () => const BookingConfirmationView(),
        binding: BookingConfirmationBinding(),
      ),
      GetPage(
        name: Routes.reviewSummary,
        page: () => const ReviewSummaryView(),
        binding: ReviewSummaryBinding(),
      ),
      GetPage(
        name: Routes.paymentMethods,
        page: () => const PaymentMethodsView(),
        binding: PaymentMethodsBinding(),
      ),
      GetPage(
        name: Routes.addCard,
        page: () => const AddCardView(),
        binding: AddCardBinding(),
      ),
      GetPage(
        name: Routes.paymentSuccess,
        page: () => const PaymentSuccessView(),
        binding: PaymentSuccessBinding(),
      ),
      GetPage(
        name: Routes.eReceipt,
        page: () => const EReceiptView(),
        binding: EReceiptBinding(),
      ),
      GetPage(
        name: Routes.chatDetail,
        page: () => const ChatDetailView(),
        binding: ChatDetailBinding(),
      ),
      GetPage(
        name: Routes.editProfile,
        page: () => const EditProfileView(),
        binding: EditProfileBinding(),
      ),
      GetPage(
        name: Routes.notifications,
        page: () => const NotificationsView(),
        binding: NotificationsBinding(),
      ),
      GetPage(
        name: Routes.tripManagement,
        page: () => const TripManagementView(),
        binding: TripManagementBinding(),
      ),
      GetPage(
        name: Routes.checkIn,
        page: () => const CheckInView(),
        binding: CheckInBinding(),
      ),
      GetPage(
        name: Routes.checkOut,
        page: () => const CheckOutView(),
        binding: CheckOutBinding(),
      ),
    ];
  }
}
