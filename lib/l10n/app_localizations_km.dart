// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Khmer Central Khmer (`km`).
class AppLocalizationsKm extends AppLocalizations {
  AppLocalizationsKm([String locale = 'km']) : super(locale);

  @override
  String get appName => 'tinh';

  @override
  String get ok => 'យល់ព្រម';

  @override
  String get cancel => 'បោះបង់';

  @override
  String get close => 'បិទ';

  @override
  String get back => 'ត្រឡប់ក្រោយ';

  @override
  String get save => 'រក្សាទុក';

  @override
  String get done => 'រួចរាល់';

  @override
  String get next => 'បន្ទាប់';

  @override
  String get skip => 'រំលង';

  @override
  String get continueLabel => 'បន្ត';

  @override
  String get confirm => 'បញ្ជាក់';

  @override
  String get yes => 'បាទ/ចាស';

  @override
  String get no => 'ទេ';

  @override
  String get edit => 'កែសម្រួល';

  @override
  String get change => 'ផ្លាស់ប្តូរ';

  @override
  String get remove => 'ដកចេញ';

  @override
  String get delete => 'លុប';

  @override
  String get search => 'ស្វែងរក';

  @override
  String get apply => 'អនុវត្ត';

  @override
  String get applied => 'បានអនុវត្ត';

  @override
  String get seeAll => 'មើលទាំងអស់';

  @override
  String get tryAgain => 'ព្យាយាមម្តងទៀត';

  @override
  String get loading => 'កំពុងផ្ទុក…';

  @override
  String get free => 'ឥតគិតថ្លៃ';

  @override
  String minutes(int count) {
    return '$count នាទី';
  }

  @override
  String itemsCount(int count) {
    return '$count មុខ';
  }

  @override
  String get errorGenericTitle => 'មានបញ្ហាកើតឡើង';

  @override
  String get errorGenericMessage => 'សូមព្យាយាមម្តងទៀតក្នុងពេលបន្តិចទៀត។';

  @override
  String get errorNoInternet => 'គ្មានការតភ្ជាប់អ៊ីនធឺណិត';

  @override
  String get errorCheckConnection =>
      'សូមពិនិត្យការតភ្ជាប់អ៊ីនធឺណិតរបស់លោកអ្នក ហើយព្យាយាមម្តងទៀត។';

  @override
  String get errorServer =>
      'ម៉ាស៊ីនមេមិនអាចដំណើរការបានទេនៅពេលនេះ។ សូមព្យាយាមម្តងទៀតនៅពេលក្រោយ។';

  @override
  String get errorSessionExpired =>
      'សម័យប្រើប្រាស់របស់លោកអ្នកបានផុតកំណត់។ សូមចូលគណនីម្តងទៀត។';

  @override
  String get offlineBanner =>
      'លោកអ្នកកំពុងប្រើប្រាស់ក្រៅបណ្តាញ។ ព័ត៌មានខ្លះអាចមិនមែនជាព័ត៌មានចុងក្រោយ។';

  @override
  String get validationRequired => 'សូមបំពេញព័ត៌មាននេះ។';

  @override
  String get validationEmail => 'សូមបញ្ចូលអាសយដ្ឋានអ៊ីមែលឱ្យបានត្រឹមត្រូវ។';

  @override
  String get validationPhone => 'សូមបញ្ចូលលេខទូរសព្ទឱ្យបានត្រឹមត្រូវ។';

  @override
  String validationPasswordLength(int min) {
    return 'ពាក្យសម្ងាត់ត្រូវមានយ៉ាងហោចណាស់ $min តួអក្សរ។';
  }

  @override
  String get validationPasswordMatch => 'ពាក្យសម្ងាត់មិនដូចគ្នាទេ។';

  @override
  String validationOtp(int length) {
    return 'សូមបញ្ចូលលេខកូដ $length ខ្ទង់។';
  }

  @override
  String get navHome => 'ទំព័រដើម';

  @override
  String get navAssistant => 'tinh AI';

  @override
  String get navSaved => 'បានរក្សាទុក';

  @override
  String get navProfile => 'ប្រវត្តិរូប';

  @override
  String get welcomeTitle => 'សូមស្វាគមន៍';

  @override
  String get welcomeHeadlineLine1 => 'អ្វីៗដែលលោកអ្នកពេញចិត្ត';

  @override
  String get welcomeHeadlineLine2 => 'ដឹកជូនយ៉ាងរហ័ស។';

  @override
  String get welcomeBody =>
      'ឧបករណ៍អេឡិចត្រូនិក សម្លៀកបំពាក់ និងគ្រឿងប្រើប្រាស់ក្នុងផ្ទះ ពីហាងនៅក្បែរលោកអ្នក ដឹកជូនដល់ផ្ទះក្នុងថ្ងៃតែមួយ។';

  @override
  String welcomeRatingChip(String rating, String count) {
    return '$rating · អ្នកទិញ $count នាក់';
  }

  @override
  String get sameDayDelivery => 'ដឹកជូនក្នុងថ្ងៃតែមួយ';

  @override
  String get acrossPhnomPenh => 'ទូទាំងរាជធានីភ្នំពេញ';

  @override
  String get getStarted => 'ចាប់ផ្តើម';

  @override
  String get haveAccount => 'ខ្ញុំមានគណនីរួចហើយ';

  @override
  String get loginTitleLine1 => 'សូមស្វាគមន៍ការត្រឡប់មកកាន់';

  @override
  String get loginTitleLine2 => 'tinh វិញ។';

  @override
  String get loginSubtitle =>
      'សូមចូលគណនី ដើម្បីមើលកន្ត្រក ការបញ្ជាទិញ និងទំនិញដែលបានរក្សាទុក។';

  @override
  String get phoneOrEmail => 'លេខទូរសព្ទ ឬអ៊ីមែល';

  @override
  String get phoneOrEmailHint => '012 345 678';

  @override
  String get password => 'ពាក្យសម្ងាត់';

  @override
  String get showPassword => 'បង្ហាញពាក្យសម្ងាត់';

  @override
  String get hidePassword => 'លាក់ពាក្យសម្ងាត់';

  @override
  String get forgotPassword => 'ភ្លេចពាក្យសម្ងាត់?';

  @override
  String get logIn => 'ចូលគណនី';

  @override
  String get orContinueWith => 'ឬបន្តជាមួយ';

  @override
  String get continueWithGoogle => 'Google';

  @override
  String get continueWithTelegram => 'Telegram';

  @override
  String get newToTinh => 'ទើបប្រើ tinh លើកដំបូងមែនទេ?';

  @override
  String get createAccount => 'បង្កើតគណនី';

  @override
  String get errorWrongPassword =>
      'ពាក្យសម្ងាត់មិនត្រឹមត្រូវ។ សូមព្យាយាមម្តងទៀត ឬកំណត់ពាក្យសម្ងាត់ឡើងវិញ។';

  @override
  String get errorAccountNotFound =>
      'រកមិនឃើញគណនីដែលប្រើលេខទូរសព្ទ ឬអ៊ីមែលនេះទេ។';

  @override
  String get signUpTitle => 'បង្កើតគណនីរបស់លោកអ្នក';

  @override
  String get fullName => 'ឈ្មោះពេញ';

  @override
  String get confirmPassword => 'បញ្ជាក់ពាក្យសម្ងាត់';

  @override
  String get signUp => 'ចុះឈ្មោះ';

  @override
  String get alreadyHaveAccount => 'មានគណនីរួចហើយមែនទេ?';

  @override
  String get agreeToTerms =>
      'ដោយបន្ត លោកអ្នកយល់ព្រមលើលក្ខខណ្ឌប្រើប្រាស់ និងគោលការណ៍ឯកជនភាពរបស់យើង។';

  @override
  String get verifyPhoneTitle => 'ផ្ទៀងផ្ទាត់លេខទូរសព្ទរបស់លោកអ្នក';

  @override
  String otpSent(String phone) {
    return 'យើងបានផ្ញើលេខកូដផ្ទៀងផ្ទាត់ទៅកាន់ $phone។';
  }

  @override
  String get verify => 'ផ្ទៀងផ្ទាត់';

  @override
  String get resendCode => 'ផ្ញើលេខកូដម្តងទៀត';

  @override
  String resendCodeIn(int seconds) {
    return 'ផ្ញើលេខកូដម្តងទៀតក្នុងរយៈពេល $seconds វិនាទី';
  }

  @override
  String get resetPasswordTitle => 'កំណត់ពាក្យសម្ងាត់ឡើងវិញ';

  @override
  String get resetPasswordMessage =>
      'សូមបញ្ចូលលេខទូរសព្ទ ឬអ៊ីមែលរបស់លោកអ្នក ហើយយើងនឹងផ្ញើលេខកូដសម្រាប់កំណត់ពាក្យសម្ងាត់ឡើងវិញ។';

  @override
  String get sendCode => 'ផ្ញើលេខកូដ';

  @override
  String get newPassword => 'ពាក្យសម្ងាត់ថ្មី';

  @override
  String get passwordUpdated =>
      'ពាក្យសម្ងាត់របស់លោកអ្នកត្រូវបានធ្វើបច្ចុប្បន្នភាព។';

  @override
  String get deliveryTo => 'ដឹកជូនទៅកាន់';

  @override
  String get changeLocation => 'ផ្លាស់ប្តូរទីតាំងដឹកជូន';

  @override
  String get homeHeadlineLine1 => 'អ្វីៗដែលលោកអ្នកត្រូវការ';

  @override
  String get homeHeadlineLine2 => 'ដឹកជូនក្នុងថ្ងៃនេះ។';

  @override
  String get searchHint => 'ស្វែងរកទំនិញ និងហាង…';

  @override
  String get scanBarcode => 'ស្កេនបាកូដ';

  @override
  String get cart => 'កន្ត្រក';

  @override
  String cartWithCount(int count) {
    return 'កន្ត្រក មានទំនិញ $count មុខ';
  }

  @override
  String get categoryPhones => 'ទូរសព្ទ';

  @override
  String get categoryAudio => 'សំឡេង';

  @override
  String get categoryFashion => 'សម្លៀកបំពាក់';

  @override
  String get categoryHome => 'គ្រឿងក្នុងផ្ទះ';

  @override
  String get categoryBeauty => 'សម្ផស្ស';

  @override
  String get categoryMore => 'ផ្សេងៗ';

  @override
  String get popularNearYou => 'ពេញនិយមនៅក្បែរលោកអ្នក';

  @override
  String get notifications => 'ការជូនដំណឹង';

  @override
  String searchInCategory(String category) {
    return 'ស្វែងរកក្នុង$category…';
  }

  @override
  String get filters => 'តម្រង';

  @override
  String get promoTitle => 'ជម្រើសពិសេសប្រចាំសប្តាហ៍';

  @override
  String promoSubtitle(int percent) {
    return 'បញ្ចុះតម្លៃរហូតដល់ $percent% លើទំនិញជ្រើសរើស';
  }

  @override
  String get shopNow => 'ទិញឥឡូវនេះ';

  @override
  String get bestSellers => 'លក់ដាច់បំផុត';

  @override
  String get newArrivals => 'ទំនិញថ្មីៗ';

  @override
  String get sortBy => 'តម្រៀបតាម';

  @override
  String get sortPopular => 'ពេញនិយមបំផុត';

  @override
  String get sortPriceLowHigh => 'តម្លៃ៖ ពីទាបទៅខ្ពស់';

  @override
  String get sortPriceHighLow => 'តម្លៃ៖ ពីខ្ពស់ទៅទាប';

  @override
  String get sortNewest => 'ថ្មីបំផុត';

  @override
  String get priceRange => 'ចន្លោះតម្លៃ';

  @override
  String get clearAll => 'សម្អាតទាំងអស់';

  @override
  String showResults(int count) {
    return 'បង្ហាញលទ្ធផល $count';
  }

  @override
  String get noResultsTitle => 'រកមិនឃើញលទ្ធផល';

  @override
  String get noResultsMessage =>
      'សូមសាកល្បងពាក្យគន្លឹះផ្សេង ឬកែតម្រងរបស់លោកអ្នក។';

  @override
  String get tagNew => 'ថ្មី';

  @override
  String get tagBestseller => 'លក់ដាច់';

  @override
  String get tagInStock => 'មានក្នុងស្តុក';

  @override
  String get tagOutOfStock => 'អស់ពីស្តុក';

  @override
  String tagDiscount(int percent) {
    return '−$percent%';
  }

  @override
  String soldCount(String count) {
    return 'លក់បាន $count';
  }

  @override
  String ratingSemantics(String rating) {
    return 'ទទួលបានការវាយតម្លៃ $rating លើ 5';
  }

  @override
  String reviewsCount(int count) {
    return '($count មតិវាយតម្លៃ)';
  }

  @override
  String get productDetails => 'ព័ត៌មានលម្អិត';

  @override
  String get color => 'ពណ៌';

  @override
  String get quantity => 'បរិមាណ';

  @override
  String get decreaseQuantity => 'បន្ថយបរិមាណ';

  @override
  String get increaseQuantity => 'បង្កើនបរិមាណ';

  @override
  String get addToCart => 'បន្ថែមទៅកន្ត្រក';

  @override
  String addToCartWithPrice(String price) {
    return 'បន្ថែមទៅកន្ត្រក · $price';
  }

  @override
  String addItemToCart(String name) {
    return 'បន្ថែម $name ទៅកន្ត្រក';
  }

  @override
  String get addedToCart => 'បានបន្ថែមទៅកន្ត្រករបស់លោកអ្នក។';

  @override
  String get viewCart => 'មើលកន្ត្រក';

  @override
  String get saveItem => 'រក្សាទុក';

  @override
  String get removeFromSaved => 'ដកចេញពីបញ្ជីរក្សាទុក';

  @override
  String get freeDeliveryToday => 'ដឹកជូនដោយឥតគិតថ្លៃក្នុងថ្ងៃនេះ';

  @override
  String orderWithin(int hours) {
    return 'សូមបញ្ជាទិញក្នុងរយៈពេល $hours ម៉ោង · សម្រាប់តែរាជធានីភ្នំពេញ';
  }

  @override
  String get description => 'ការពិពណ៌នា';

  @override
  String get specifications => 'លក្ខណៈបច្ចេកទេស';

  @override
  String get reviews => 'មតិវាយតម្លៃ';

  @override
  String get writeReview => 'សរសេរមតិវាយតម្លៃ';

  @override
  String get outOfStockMessage => 'ទំនិញនេះអស់ពីស្តុកជាបណ្តោះអាសន្ន។';

  @override
  String get notifyMe => 'ជូនដំណឹងខ្ញុំនៅពេលមានក្នុងស្តុកវិញ';

  @override
  String get myCart => 'កន្ត្រករបស់ខ្ញុំ';

  @override
  String get clearCart => 'សម្អាតកន្ត្រក';

  @override
  String get clearCartConfirm => 'តើលោកអ្នកចង់ដកទំនិញទាំងអស់ចេញពីកន្ត្រកមែនទេ?';

  @override
  String removeItemConfirm(String name) {
    return 'ដក $name ចេញពីកន្ត្រករបស់លោកអ្នកមែនទេ?';
  }

  @override
  String get promoCode => 'លេខកូដបញ្ចុះតម្លៃ';

  @override
  String get promoInvalid =>
      'លេខកូដបញ្ចុះតម្លៃនេះមិនត្រឹមត្រូវ ឬបានផុតកំណត់ហើយ។';

  @override
  String get subtotal => 'សរុបរង';

  @override
  String promoDiscount(String code) {
    return 'បញ្ចុះតម្លៃ ($code)';
  }

  @override
  String get deliveryFee => 'ថ្លៃដឹកជញ្ជូន';

  @override
  String get total => 'សរុប';

  @override
  String get checkout => 'ទូទាត់ប្រាក់';

  @override
  String get cartEmptyTitle => 'កន្ត្រករបស់លោកអ្នកនៅទទេ';

  @override
  String get cartEmptyMessage =>
      'សូមបន្ថែមទំនិញដែលលោកអ្នកពេញចិត្ត ហើយទំនិញទាំងនោះនឹងបង្ហាញនៅទីនេះ។';

  @override
  String get startShopping => 'ចាប់ផ្តើមទិញទំនិញ';

  @override
  String get checkoutTitle => 'ការទូទាត់ប្រាក់';

  @override
  String get deliverTo => 'ដឹកជូនទៅកាន់';

  @override
  String get addressLabelHome => 'ផ្ទះ';

  @override
  String get addressLabelWork => 'កន្លែងធ្វើការ';

  @override
  String get addressLabelOther => 'ផ្សេងៗ';

  @override
  String get deliveryTime => 'ពេលវេលាដឹកជូន';

  @override
  String get deliveryNow => 'ឥឡូវនេះ';

  @override
  String get deliveryTonight => 'យប់នេះ';

  @override
  String get deliveryTomorrow => 'ថ្ងៃស្អែក';

  @override
  String deliveryMinutesRange(int from, int to) {
    return '$from–$to នាទី';
  }

  @override
  String get paymentMethod => 'វិធីទូទាត់';

  @override
  String get paymentKhqr => 'KHQR';

  @override
  String get paymentKhqrSubtitle => 'ABA, ACLEDA, Wing ឬកម្មវិធីធនាគារណាមួយ';

  @override
  String get paymentCash => 'ទូទាត់ជាសាច់ប្រាក់ពេលទទួលទំនិញ';

  @override
  String get paymentCashSubtitle =>
      'ទូទាត់ជូនអ្នកដឹកជាប្រាក់ដុល្លារ ឬប្រាក់រៀល';

  @override
  String get paymentCard => 'កាតឥណទាន ឬកាតឥណពន្ធ';

  @override
  String get paymentCardSubtitle => 'Visa, Mastercard, UnionPay';

  @override
  String itemsAfterPromo(int count) {
    return '$count មុខ · បន្ទាប់ពីបញ្ចុះតម្លៃ';
  }

  @override
  String get noteForRider => 'កំណត់ចំណាំសម្រាប់អ្នកដឹក';

  @override
  String get noteForRiderHint => 'ឧទាហរណ៍៖ សូមទូរសព្ទមកពេលមកដល់';

  @override
  String get placeOrder => 'បញ្ជាទិញ';

  @override
  String get scanToPay => 'ស្កេនដើម្បីទូទាត់';

  @override
  String get khqrInstructions =>
      'សូមបើកកម្មវិធីធនាគាររបស់លោកអ្នក ហើយស្កេនកូដ KHQR នេះ។';

  @override
  String paymentExpiresIn(String time) {
    return 'កូដនេះនឹងផុតកំណត់ក្នុងរយៈពេល $time';
  }

  @override
  String get paymentSuccess => 'ការទូទាត់បានជោគជ័យ';

  @override
  String get paymentFailed => 'ការទូទាត់មិនបានជោគជ័យទេ។ សូមព្យាយាមម្តងទៀត។';

  @override
  String get paymentPending => 'កំពុងរង់ចាំការបញ្ជាក់ការទូទាត់…';

  @override
  String get orderStatus => 'ស្ថានភាពការបញ្ជាទិញ';

  @override
  String get orderPlaced => 'ការបញ្ជាទិញបានជោគជ័យ!';

  @override
  String orderNumberEta(String number, String eta) {
    return 'ការបញ្ជាទិញលេខ #$number · នឹងមកដល់ថ្ងៃនេះ $eta';
  }

  @override
  String get stepConfirmed => 'បានបញ្ជាក់ការបញ្ជាទិញ';

  @override
  String stepPacked(String store) {
    return 'បានវេចខ្ចប់នៅ $store';
  }

  @override
  String get stepOnTheWay => 'កំពុងដឹកជូន';

  @override
  String get stepDelivered => 'បានដឹកជូនដល់ហើយ';

  @override
  String riderDistance(String distance) {
    return 'អ្នកដឹកនៅចម្ងាយ $distance គ.ម.';
  }

  @override
  String estimatedTime(String time) {
    return 'ប៉ាន់ស្មាន $time';
  }

  @override
  String paidWith(String method) {
    return 'បានទូទាត់តាម $method';
  }

  @override
  String get yourRider => 'អ្នកដឹករបស់លោកអ្នក';

  @override
  String get callRider => 'ទូរសព្ទទៅអ្នកដឹក';

  @override
  String get backToHome => 'ត្រឡប់ទៅទំព័រដើម';

  @override
  String get trackOnMap => 'តាមដានលើផែនទី';

  @override
  String get cancelOrder => 'បោះបង់ការបញ្ជាទិញ';

  @override
  String get cancelOrderConfirm =>
      'តើលោកអ្នកពិតជាចង់បោះបង់ការបញ្ជាទិញនេះមែនទេ?';

  @override
  String get orderCancelled => 'ការបញ្ជាទិញរបស់លោកអ្នកត្រូវបានបោះបង់។';

  @override
  String get myOrders => 'ការបញ្ជាទិញរបស់ខ្ញុំ';

  @override
  String ordersActive(int count) {
    return '$count កំពុងដំណើរការ';
  }

  @override
  String get reorder => 'បញ្ជាទិញម្តងទៀត';

  @override
  String get rateOrder => 'វាយតម្លៃការបញ្ជាទិញ';

  @override
  String get ordersEmptyTitle => 'មិនទាន់មានការបញ្ជាទិញនៅឡើយទេ';

  @override
  String get ordersEmptyMessage =>
      'ការបញ្ជាទិញរបស់លោកអ្នកនឹងបង្ហាញនៅទីនេះ បន្ទាប់ពីលោកអ្នកបានបញ្ជាទិញ។';

  @override
  String get savedTitle => 'បានរក្សាទុក';

  @override
  String savedCount(int count) {
    return 'បានរក្សាទុក · $count';
  }

  @override
  String get filterAll => 'ទាំងអស់';

  @override
  String get filterPriceDrops => 'តម្លៃធ្លាក់ចុះ';

  @override
  String get filterBackInStock => 'មានក្នុងស្តុកវិញ';

  @override
  String get savedEmptyTitle => 'មិនទាន់មានទំនិញដែលបានរក្សាទុកនៅឡើយទេ';

  @override
  String get savedEmptyMessage =>
      'សូមចុចលើរូបបេះដូងនៅលើទំនិញណាមួយ ដើម្បីរក្សាទុកនៅទីនេះ។';

  @override
  String get browseProducts => 'រកមើលទំនិញ';

  @override
  String get profileTitle => 'ប្រវត្តិរូប';

  @override
  String get editProfile => 'កែសម្រួលប្រវត្តិរូប';

  @override
  String get statOrders => 'ការបញ្ជាទិញ';

  @override
  String get statSaved => 'បានរក្សាទុក';

  @override
  String get statPoints => 'ពិន្ទុ';

  @override
  String get addresses => 'អាសយដ្ឋាន';

  @override
  String addressesSaved(int count) {
    return '$count បានរក្សាទុក';
  }

  @override
  String get paymentMethods => 'វិធីទូទាត់';

  @override
  String get language => 'ភាសា';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageKhmer => 'ខ្មែរ';

  @override
  String get languageChinese => '中文';

  @override
  String get appearance => 'រូបរាង';

  @override
  String get themeSystem => 'តាមការកំណត់ប្រព័ន្ធ';

  @override
  String get themeLight => 'ភ្លឺ';

  @override
  String get themeDark => 'ងងឹត';

  @override
  String get helpCenter => 'មជ្ឈមណ្ឌលជំនួយ';

  @override
  String get contactUs => 'ទំនាក់ទំនងមកយើង';

  @override
  String get privacyPolicy => 'គោលការណ៍ឯកជនភាព';

  @override
  String get termsOfService => 'លក្ខខណ្ឌប្រើប្រាស់';

  @override
  String appVersion(String version) {
    return 'កំណែ $version';
  }

  @override
  String get logOut => 'ចាកចេញ';

  @override
  String get logOutConfirm => 'តើលោកអ្នកពិតជាចង់ចាកចេញពីគណនីមែនទេ?';

  @override
  String get deleteAccount => 'លុបគណនី';

  @override
  String get deleteAccountConfirm =>
      'ការលុបគណនីមិនអាចត្រឡប់វិញបានទេ។ ទិន្នន័យទាំងអស់របស់លោកអ្នកនឹងត្រូវលុបជាអចិន្ត្រៃយ៍។';

  @override
  String get profileUpdated =>
      'ប្រវត្តិរូបរបស់លោកអ្នកត្រូវបានធ្វើបច្ចុប្បន្នភាព។';

  @override
  String get addAddress => 'បន្ថែមអាសយដ្ឋាន';

  @override
  String get editAddress => 'កែសម្រួលអាសយដ្ឋាន';

  @override
  String get addressLabel => 'ស្លាក';

  @override
  String get recipientName => 'ឈ្មោះអ្នកទទួល';

  @override
  String get phoneNumber => 'លេខទូរសព្ទ';

  @override
  String get houseNumber => 'ផ្ទះលេខ';

  @override
  String get street => 'ផ្លូវ';

  @override
  String get sangkatKhan => 'សង្កាត់ / ខណ្ឌ';

  @override
  String get cityProvince => 'រាជធានី / ខេត្ត';

  @override
  String get setAsDefault => 'កំណត់ជាអាសយដ្ឋានលំនាំដើម';

  @override
  String get useCurrentLocation => 'ប្រើទីតាំងបច្ចុប្បន្នរបស់ខ្ញុំ';

  @override
  String get saveAddress => 'រក្សាទុកអាសយដ្ឋាន';

  @override
  String get assistantTitle => 'tinh AI';

  @override
  String get assistantSubtitle => 'ឆ្លើយតបផ្អែកលើទំនិញក្នុងហាងរបស់យើង';

  @override
  String assistantGreeting(String name) {
    return 'សួស្តី $name! សូមប្រាប់ខ្ញុំពីអ្វីដែលលោកអ្នកត្រូវការ និងថវិការបស់លោកអ្នក ខ្ញុំនឹងស្វែងរកជូន។';
  }

  @override
  String get assistantInputHint => 'សូមសួរ tinh AI…';

  @override
  String get send => 'ផ្ញើ';

  @override
  String get suggestionCheaper => 'បង្ហាញជម្រើសដែលមានតម្លៃសមរម្យជាងនេះ';

  @override
  String get suggestionCompare => 'ប្រៀបធៀបជម្រើសពីរ';

  @override
  String get assistantTyping => 'tinh AI កំពុងសរសេរ…';

  @override
  String get assistantError =>
      'tinh AI មិនអាចឆ្លើយតបបានទេនៅពេលនេះ។ សូមព្យាយាមម្តងទៀត។';

  @override
  String get assistantDisclaimer =>
      'ចម្លើយរបស់ AI អាចមានកំហុស។ សូមពិនិត្យព័ត៌មានទំនិញមុនពេលទិញ។';

  @override
  String get newChat => 'ការសន្ទនាថ្មី';

  @override
  String get markAllRead => 'សម្គាល់ថាបានអានទាំងអស់';

  @override
  String get notificationsEmpty => 'លោកអ្នកមិនទាន់មានការជូនដំណឹងនៅឡើយទេ។';

  @override
  String notificationOrderShipped(String number) {
    return 'ការបញ្ជាទិញលេខ #$number របស់លោកអ្នកកំពុងដឹកជូន។';
  }

  @override
  String notificationOrderDelivered(String number) {
    return 'ការបញ្ជាទិញលេខ #$number របស់លោកអ្នកត្រូវបានដឹកជូនដល់ហើយ។';
  }

  @override
  String notificationPriceDrop(String name, String price) {
    return '$name ឥឡូវនេះមានតម្លៃ $price។';
  }

  @override
  String get permissionCameraTitle => 'ការអនុញ្ញាតប្រើកាមេរ៉ា';

  @override
  String get permissionCameraMessage =>
      'tinh ត្រូវការការអនុញ្ញាតប្រើកាមេរ៉ា ដើម្បីស្កេនបាកូដ និងកូដ KHQR។';

  @override
  String get permissionLocationTitle => 'ការអនុញ្ញាតប្រើទីតាំង';

  @override
  String get permissionLocationMessage =>
      'tinh ប្រើទីតាំងរបស់លោកអ្នក ដើម្បីកំណត់អាសយដ្ឋានដឹកជូន និងបង្ហាញហាងនៅក្បែរលោកអ្នក។';

  @override
  String get permissionNotificationTitle => 'ព័ត៌មានថ្មីៗអំពីការបញ្ជាទិញ';

  @override
  String get permissionNotificationMessage =>
      'សូមអនុញ្ញាតការជូនដំណឹង ដើម្បីឱ្យយើងអាចជូនដំណឹងលោកអ្នកនៅពេលការបញ្ជាទិញកំពុងដឹកជូន។';

  @override
  String get allow => 'អនុញ្ញាត';

  @override
  String get notNow => 'មិនមែនឥឡូវនេះទេ';

  @override
  String get openSettings => 'បើកការកំណត់';
}
