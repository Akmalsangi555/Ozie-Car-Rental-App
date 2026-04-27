
abstract class Routes {
  static const splashScreen = '/splash_screen';
  static const getStartedScreen = '/get_started_screen';
  static const roleSelectionScreen = '/role_selection_screen';

  // guest auth
  static const guestSignupScreen = '/guest_signup';
  static const guestLoginScreen = '/guest_login';
  static const verifyOTPScreen = '/verify_otp_screen';
  static const guestProfileScreen = '/guest_profile_screen';


  // owner auth
  static const ownerSignupScreen = '/owner_signup';
  static const ownerLoginScreen = '/owner_login';
  static const ownerOTPVerificationScreen = '/owner_otp_verify';
  static const ownerProfileScreen = '/owner_profile';
  // static const HOME = '/home';


  static const guestNavigationBar = '/guest_navigation_bar';
  static const home = '/home';
  static const filter = '/filter';
  static const searchResult = '/search-result';
  static const carDetail = '/car-detail';
  static const reviews = '/reviews';
  static const tripPreference = '/trip-preference';
  static const bookingConfirmation = '/booking-confirmation';
  static const reviewSummary = '/review-summary';
  static const paymentMethods = '/payment-methods';
  static const addCard = '/add-card';
  static const paymentSuccess = '/payment-success';
  static const eReceipt = '/e-receipt';
  static const chat = '/chat';
  static const chatDetail = '/chat-detail';
  static const profile = '/profile';
  static const editProfile = '/edit-profile';
  static const notifications = '/notifications';
  static const tripManagement = '/trip-management';
  static const checkIn = '/check-in';
  static const checkOut = '/check-out';

  // owner app
  static const ownerNavigationBar = '/owner_navigation_bar';
  static const ownerHome = '/owner_home';
  static const addEditVehicle = '/add_edit_vehicle';
  static const bookingRequests = '/booking_requests';
  static const checkInCheckOutPage = '/check_in_check_out_view';
  static const activeTrips = '/active_trips';
  static const earnings = '/earnings';
  static const ratingsReviews = '/ratings_reviews';
  static const ownerChat = '/owner_chat';
  static const ownerChatDetail = '/owner_chat_detail';
  static const ownerProfile = '/owner_profile_module';
  static const ownerEditProfile = '/owner_edit_profile';
}
