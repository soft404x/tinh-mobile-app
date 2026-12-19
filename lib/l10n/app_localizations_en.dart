// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'tinh';

  @override
  String get ok => 'OK';

  @override
  String get cancel => 'Cancel';

  @override
  String get close => 'Close';

  @override
  String get back => 'Back';

  @override
  String get save => 'Save';

  @override
  String get done => 'Done';

  @override
  String get next => 'Next';

  @override
  String get skip => 'Skip';

  @override
  String get continueLabel => 'Continue';

  @override
  String get confirm => 'Confirm';

  @override
  String get yes => 'Yes';

  @override
  String get no => 'No';

  @override
  String get edit => 'Edit';

  @override
  String get change => 'Change';

  @override
  String get remove => 'Remove';

  @override
  String get delete => 'Delete';

  @override
  String get search => 'Search';

  @override
  String get apply => 'Apply';

  @override
  String get applied => 'Applied';

  @override
  String get seeAll => 'See all';

  @override
  String get tryAgain => 'Try again';

  @override
  String get loading => 'Loading…';

  @override
  String get free => 'Free';

  @override
  String minutes(int count) {
    return '$count mins';
  }

  @override
  String itemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '1 item',
    );
    return '$_temp0';
  }

  @override
  String get errorGenericTitle => 'Something went wrong';

  @override
  String get errorGenericMessage => 'Please try again in a moment.';

  @override
  String get errorNoInternet => 'No internet connection';

  @override
  String get errorCheckConnection =>
      'Please check your internet connection and try again.';

  @override
  String get errorServer =>
      'Our server is not available at the moment. Please try again later.';

  @override
  String get errorSessionExpired =>
      'Your session has expired. Please log in again.';

  @override
  String get offlineBanner =>
      'You are offline. Some information may not be up to date.';

  @override
  String get validationRequired => 'This field is required.';

  @override
  String get validationEmail => 'Please enter a valid email address.';

  @override
  String get validationPhone => 'Please enter a valid phone number.';

  @override
  String validationPasswordLength(int min) {
    return 'Password must be at least $min characters.';
  }

  @override
  String get validationPasswordMatch => 'Passwords do not match.';

  @override
  String validationOtp(int length) {
    return 'Please enter the $length-digit code.';
  }

  @override
  String get navHome => 'Home';

  @override
  String get navAssistant => 'tinh AI';

  @override
  String get navSaved => 'Saved';

  @override
  String get navProfile => 'Profile';

  @override
  String get welcomeTitle => 'Welcome';

  @override
  String get welcomeHeadlineLine1 => 'Everything you love,';

  @override
  String get welcomeHeadlineLine2 => 'delivered fast.';

  @override
  String get welcomeBody =>
      'Gadgets, fashion and home goods from shops near you, delivered to your door the same day.';

  @override
  String welcomeRatingChip(String rating, String count) {
    return '$rating · $count shoppers';
  }

  @override
  String get sameDayDelivery => 'Same-day delivery';

  @override
  String get acrossPhnomPenh => 'Across Phnom Penh';

  @override
  String get getStarted => 'Get started';

  @override
  String get haveAccount => 'I already have an account';

  @override
  String get loginTitleLine1 => 'Welcome back to';

  @override
  String get loginTitleLine2 => 'tinh.';

  @override
  String get loginSubtitle =>
      'Log in to see your cart, orders and saved items.';

  @override
  String get phoneOrEmail => 'Phone or email';

  @override
  String get phoneOrEmailHint => '012 345 678';

  @override
  String get password => 'Password';

  @override
  String get showPassword => 'Show password';

  @override
  String get hidePassword => 'Hide password';

  @override
  String get forgotPassword => 'Forgot password?';

  @override
  String get logIn => 'Log in';

  @override
  String get orContinueWith => 'or continue with';

  @override
  String get continueWithGoogle => 'Google';

  @override
  String get continueWithTelegram => 'Telegram';

  @override
  String get newToTinh => 'New to tinh?';

  @override
  String get createAccount => 'Create an account';

  @override
  String get errorWrongPassword =>
      'Incorrect password. Please try again or reset it.';

  @override
  String get errorAccountNotFound =>
      'No account was found with this phone number or email.';

  @override
  String get signUpTitle => 'Create your account';

  @override
  String get fullName => 'Full name';

  @override
  String get confirmPassword => 'Confirm password';

  @override
  String get signUp => 'Sign up';

  @override
  String get alreadyHaveAccount => 'Already have an account?';

  @override
  String get agreeToTerms =>
      'By continuing, you agree to our Terms of Service and Privacy Policy.';

  @override
  String get verifyPhoneTitle => 'Verify your phone number';

  @override
  String otpSent(String phone) {
    return 'We have sent a verification code to $phone.';
  }

  @override
  String get verify => 'Verify';

  @override
  String get resendCode => 'Resend code';

  @override
  String resendCodeIn(int seconds) {
    return 'Resend code in ${seconds}s';
  }

  @override
  String get resetPasswordTitle => 'Reset password';

  @override
  String get resetPasswordMessage =>
      'Enter your phone number or email and we will send you a code to reset your password.';

  @override
  String get sendCode => 'Send code';

  @override
  String get newPassword => 'New password';

  @override
  String get passwordUpdated => 'Your password has been updated.';

  @override
  String get deliveryTo => 'Delivery to';

  @override
  String get changeLocation => 'Change delivery location';

  @override
  String get homeHeadlineLine1 => 'Everything you need,';

  @override
  String get homeHeadlineLine2 => 'delivered today.';

  @override
  String get searchHint => 'Search products and stores…';

  @override
  String get scanBarcode => 'Scan barcode';

  @override
  String get cart => 'Cart';

  @override
  String cartWithCount(int count) {
    return 'Cart, $count items';
  }

  @override
  String get categoryPhones => 'Phones';

  @override
  String get categoryAudio => 'Audio';

  @override
  String get categoryFashion => 'Fashion';

  @override
  String get categoryHome => 'Home';

  @override
  String get categoryBeauty => 'Beauty';

  @override
  String get categoryMore => 'More';

  @override
  String get popularNearYou => 'Popular near you';

  @override
  String get notifications => 'Notifications';

  @override
  String searchInCategory(String category) {
    return 'Search in $category…';
  }

  @override
  String get filters => 'Filters';

  @override
  String get promoTitle => 'This week\'s picks';

  @override
  String promoSubtitle(int percent) {
    return 'Up to $percent% off selected items';
  }

  @override
  String get shopNow => 'Shop now';

  @override
  String get bestSellers => 'Best sellers';

  @override
  String get newArrivals => 'New arrivals';

  @override
  String get sortBy => 'Sort by';

  @override
  String get sortPopular => 'Most popular';

  @override
  String get sortPriceLowHigh => 'Price: low to high';

  @override
  String get sortPriceHighLow => 'Price: high to low';

  @override
  String get sortNewest => 'Newest';

  @override
  String get priceRange => 'Price range';

  @override
  String get clearAll => 'Clear all';

  @override
  String showResults(int count) {
    return 'Show $count results';
  }

  @override
  String get noResultsTitle => 'No results found';

  @override
  String get noResultsMessage =>
      'Please try a different keyword or adjust your filters.';

  @override
  String get tagNew => 'NEW';

  @override
  String get tagBestseller => 'BESTSELLER';

  @override
  String get tagInStock => 'IN STOCK';

  @override
  String get tagOutOfStock => 'OUT OF STOCK';

  @override
  String tagDiscount(int percent) {
    return '−$percent%';
  }

  @override
  String soldCount(String count) {
    return '$count sold';
  }

  @override
  String ratingSemantics(String rating) {
    return 'Rated $rating out of 5';
  }

  @override
  String reviewsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '($count reviews)',
      one: '(1 review)',
    );
    return '$_temp0';
  }

  @override
  String get productDetails => 'Details';

  @override
  String get color => 'Color';

  @override
  String get quantity => 'Quantity';

  @override
  String get decreaseQuantity => 'Decrease quantity';

  @override
  String get increaseQuantity => 'Increase quantity';

  @override
  String get addToCart => 'Add to cart';

  @override
  String addToCartWithPrice(String price) {
    return 'Add to cart · $price';
  }

  @override
  String addItemToCart(String name) {
    return 'Add $name to cart';
  }

  @override
  String get addedToCart => 'Added to your cart.';

  @override
  String get viewCart => 'View cart';

  @override
  String get saveItem => 'Save';

  @override
  String get removeFromSaved => 'Remove from saved';

  @override
  String get freeDeliveryToday => 'Free delivery today';

  @override
  String orderWithin(int hours) {
    return 'Order within $hours h · Phnom Penh only';
  }

  @override
  String get description => 'Description';

  @override
  String get specifications => 'Specifications';

  @override
  String get reviews => 'Reviews';

  @override
  String get writeReview => 'Write a review';

  @override
  String get outOfStockMessage => 'This item is currently out of stock.';

  @override
  String get notifyMe => 'Notify me when available';

  @override
  String get myCart => 'My cart';

  @override
  String get clearCart => 'Clear cart';

  @override
  String get clearCartConfirm =>
      'Do you want to remove all items from your cart?';

  @override
  String removeItemConfirm(String name) {
    return 'Remove $name from your cart?';
  }

  @override
  String get promoCode => 'Promo code';

  @override
  String get promoInvalid => 'This promo code is invalid or has expired.';

  @override
  String get subtotal => 'Subtotal';

  @override
  String promoDiscount(String code) {
    return 'Promo ($code)';
  }

  @override
  String get deliveryFee => 'Delivery';

  @override
  String get total => 'Total';

  @override
  String get checkout => 'Checkout';

  @override
  String get cartEmptyTitle => 'Your cart is empty';

  @override
  String get cartEmptyMessage =>
      'Add items you like and they will appear here.';

  @override
  String get startShopping => 'Start shopping';

  @override
  String get checkoutTitle => 'Checkout';

  @override
  String get deliverTo => 'Deliver to';

  @override
  String get addressLabelHome => 'Home';

  @override
  String get addressLabelWork => 'Work';

  @override
  String get addressLabelOther => 'Other';

  @override
  String get deliveryTime => 'Delivery time';

  @override
  String get deliveryNow => 'Now';

  @override
  String get deliveryTonight => 'Tonight';

  @override
  String get deliveryTomorrow => 'Tomorrow';

  @override
  String deliveryMinutesRange(int from, int to) {
    return '$from–$to min';
  }

  @override
  String get paymentMethod => 'Payment method';

  @override
  String get paymentKhqr => 'KHQR';

  @override
  String get paymentKhqrSubtitle => 'ABA, ACLEDA, Wing or any bank app';

  @override
  String get paymentCash => 'Cash on delivery';

  @override
  String get paymentCashSubtitle => 'Pay the rider in USD or riel';

  @override
  String get paymentCard => 'Credit or debit card';

  @override
  String get paymentCardSubtitle => 'Visa, Mastercard, UnionPay';

  @override
  String itemsAfterPromo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items · after promo',
      one: '1 item · after promo',
    );
    return '$_temp0';
  }

  @override
  String get noteForRider => 'Note for the rider';

  @override
  String get noteForRiderHint => 'For example: please call when you arrive';

  @override
  String get placeOrder => 'Place order';

  @override
  String get scanToPay => 'Scan to pay';

  @override
  String get khqrInstructions =>
      'Open your banking app and scan this KHQR code.';

  @override
  String paymentExpiresIn(String time) {
    return 'This code expires in $time';
  }

  @override
  String get paymentSuccess => 'Payment successful';

  @override
  String get paymentFailed => 'Payment was not successful. Please try again.';

  @override
  String get paymentPending => 'Waiting for payment confirmation…';

  @override
  String get orderStatus => 'Order status';

  @override
  String get orderPlaced => 'Order placed!';

  @override
  String orderNumberEta(String number, String eta) {
    return 'Order #$number · Arriving today, $eta';
  }

  @override
  String get stepConfirmed => 'Order confirmed';

  @override
  String stepPacked(String store) {
    return 'Packed at $store';
  }

  @override
  String get stepOnTheWay => 'On the way';

  @override
  String get stepDelivered => 'Delivered';

  @override
  String riderDistance(String distance) {
    return 'Rider is $distance km away';
  }

  @override
  String estimatedTime(String time) {
    return 'Estimated $time';
  }

  @override
  String paidWith(String method) {
    return 'Paid with $method';
  }

  @override
  String get yourRider => 'Your rider';

  @override
  String get callRider => 'Call rider';

  @override
  String get backToHome => 'Back to home';

  @override
  String get trackOnMap => 'Track on map';

  @override
  String get cancelOrder => 'Cancel order';

  @override
  String get cancelOrderConfirm =>
      'Are you sure you want to cancel this order?';

  @override
  String get orderCancelled => 'Your order has been cancelled.';

  @override
  String get myOrders => 'My orders';

  @override
  String ordersActive(int count) {
    return '$count active';
  }

  @override
  String get reorder => 'Order again';

  @override
  String get rateOrder => 'Rate your order';

  @override
  String get ordersEmptyTitle => 'No orders yet';

  @override
  String get ordersEmptyMessage =>
      'Your orders will appear here after you place one.';

  @override
  String get savedTitle => 'Saved';

  @override
  String savedCount(int count) {
    return 'Saved · $count';
  }

  @override
  String get filterAll => 'All';

  @override
  String get filterPriceDrops => 'Price drops';

  @override
  String get filterBackInStock => 'Back in stock';

  @override
  String get savedEmptyTitle => 'Nothing saved yet';

  @override
  String get savedEmptyMessage =>
      'Tap the heart on any product to keep it here.';

  @override
  String get browseProducts => 'Browse products';

  @override
  String get profileTitle => 'Profile';

  @override
  String get editProfile => 'Edit profile';

  @override
  String get statOrders => 'Orders';

  @override
  String get statSaved => 'Saved';

  @override
  String get statPoints => 'Points';

  @override
  String get addresses => 'Addresses';

  @override
  String addressesSaved(int count) {
    return '$count saved';
  }

  @override
  String get paymentMethods => 'Payment methods';

  @override
  String get language => 'Language';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageKhmer => 'ខ្មែរ';

  @override
  String get languageChinese => '中文';

  @override
  String get appearance => 'Appearance';

  @override
  String get themeSystem => 'System default';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get helpCenter => 'Help center';

  @override
  String get contactUs => 'Contact us';

  @override
  String get privacyPolicy => 'Privacy policy';

  @override
  String get termsOfService => 'Terms of service';

  @override
  String appVersion(String version) {
    return 'Version $version';
  }

  @override
  String get logOut => 'Log out';

  @override
  String get logOutConfirm => 'Are you sure you want to log out?';

  @override
  String get deleteAccount => 'Delete account';

  @override
  String get deleteAccountConfirm =>
      'Deleting your account cannot be undone. All of your data will be permanently removed.';

  @override
  String get profileUpdated => 'Your profile has been updated.';

  @override
  String get addAddress => 'Add address';

  @override
  String get editAddress => 'Edit address';

  @override
  String get addressLabel => 'Label';

  @override
  String get recipientName => 'Recipient name';

  @override
  String get phoneNumber => 'Phone number';

  @override
  String get houseNumber => 'House number';

  @override
  String get street => 'Street';

  @override
  String get sangkatKhan => 'Sangkat / Khan';

  @override
  String get cityProvince => 'City / Province';

  @override
  String get setAsDefault => 'Set as default address';

  @override
  String get useCurrentLocation => 'Use my current location';

  @override
  String get saveAddress => 'Save address';

  @override
  String get assistantTitle => 'tinh AI';

  @override
  String get assistantSubtitle => 'Answers from our catalog';

  @override
  String assistantGreeting(String name) {
    return 'Hello $name! Please tell me what you need and your budget, and I will find it for you.';
  }

  @override
  String get assistantInputHint => 'Ask tinh AI anything…';

  @override
  String get send => 'Send';

  @override
  String get suggestionCheaper => 'Show more affordable options';

  @override
  String get suggestionCompare => 'Compare two options';

  @override
  String get assistantTyping => 'tinh AI is typing…';

  @override
  String get assistantError =>
      'tinh AI cannot respond at the moment. Please try again.';

  @override
  String get assistantDisclaimer =>
      'AI answers may contain mistakes. Please check product details before buying.';

  @override
  String get newChat => 'New chat';

  @override
  String get markAllRead => 'Mark all as read';

  @override
  String get notificationsEmpty => 'You have no notifications yet.';

  @override
  String notificationOrderShipped(String number) {
    return 'Your order #$number is on the way.';
  }

  @override
  String notificationOrderDelivered(String number) {
    return 'Your order #$number has been delivered.';
  }

  @override
  String notificationPriceDrop(String name, String price) {
    return '$name is now $price.';
  }

  @override
  String get permissionCameraTitle => 'Camera access';

  @override
  String get permissionCameraMessage =>
      'tinh needs camera access to scan barcodes and KHQR codes.';

  @override
  String get permissionLocationTitle => 'Location access';

  @override
  String get permissionLocationMessage =>
      'tinh uses your location to set your delivery address and show shops near you.';

  @override
  String get permissionNotificationTitle => 'Order updates';

  @override
  String get permissionNotificationMessage =>
      'Allow notifications so we can tell you when your order is on the way.';

  @override
  String get allow => 'Allow';

  @override
  String get notNow => 'Not now';

  @override
  String get openSettings => 'Open settings';
}
