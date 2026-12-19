// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get appName => 'tinh';

  @override
  String get ok => '确定';

  @override
  String get cancel => '取消';

  @override
  String get close => '关闭';

  @override
  String get back => '返回';

  @override
  String get save => '保存';

  @override
  String get done => '完成';

  @override
  String get next => '下一步';

  @override
  String get skip => '跳过';

  @override
  String get continueLabel => '继续';

  @override
  String get confirm => '确认';

  @override
  String get yes => '是';

  @override
  String get no => '否';

  @override
  String get edit => '编辑';

  @override
  String get change => '更改';

  @override
  String get remove => '移除';

  @override
  String get delete => '删除';

  @override
  String get search => '搜索';

  @override
  String get apply => '使用';

  @override
  String get applied => '已使用';

  @override
  String get seeAll => '查看全部';

  @override
  String get tryAgain => '重试';

  @override
  String get loading => '正在加载…';

  @override
  String get free => '免费';

  @override
  String minutes(int count) {
    return '$count 分钟';
  }

  @override
  String itemsCount(int count) {
    return '$count 件商品';
  }

  @override
  String get errorGenericTitle => '出现问题';

  @override
  String get errorGenericMessage => '请稍后重试。';

  @override
  String get errorNoInternet => '无网络连接';

  @override
  String get errorCheckConnection => '请检查您的网络连接后重试。';

  @override
  String get errorServer => '服务器暂时无法使用，请稍后重试。';

  @override
  String get errorSessionExpired => '您的登录已过期，请重新登录。';

  @override
  String get offlineBanner => '您当前处于离线状态，部分信息可能不是最新的。';

  @override
  String get validationRequired => '此项为必填项。';

  @override
  String get validationEmail => '请输入有效的电子邮箱地址。';

  @override
  String get validationPhone => '请输入有效的手机号码。';

  @override
  String validationPasswordLength(int min) {
    return '密码长度至少为 $min 个字符。';
  }

  @override
  String get validationPasswordMatch => '两次输入的密码不一致。';

  @override
  String validationOtp(int length) {
    return '请输入 $length 位验证码。';
  }

  @override
  String get navHome => '首页';

  @override
  String get navAssistant => 'tinh AI';

  @override
  String get navSaved => '收藏';

  @override
  String get navProfile => '我的';

  @override
  String get welcomeTitle => '欢迎';

  @override
  String get welcomeHeadlineLine1 => '您喜爱的一切，';

  @override
  String get welcomeHeadlineLine2 => '快速送达。';

  @override
  String get welcomeBody => '来自您附近商店的数码产品、服饰和家居用品，当日送货上门。';

  @override
  String welcomeRatingChip(String rating, String count) {
    return '$rating · $count 位顾客';
  }

  @override
  String get sameDayDelivery => '当日送达';

  @override
  String get acrossPhnomPenh => '覆盖金边全市';

  @override
  String get getStarted => '开始使用';

  @override
  String get haveAccount => '我已有账户';

  @override
  String get loginTitleLine1 => '欢迎回到';

  @override
  String get loginTitleLine2 => 'tinh。';

  @override
  String get loginSubtitle => '请登录以查看您的购物车、订单和收藏商品。';

  @override
  String get phoneOrEmail => '手机号或电子邮箱';

  @override
  String get phoneOrEmailHint => '012 345 678';

  @override
  String get password => '密码';

  @override
  String get showPassword => '显示密码';

  @override
  String get hidePassword => '隐藏密码';

  @override
  String get forgotPassword => '忘记密码？';

  @override
  String get logIn => '登录';

  @override
  String get orContinueWith => '或使用以下方式继续';

  @override
  String get continueWithGoogle => 'Google';

  @override
  String get continueWithTelegram => 'Telegram';

  @override
  String get newToTinh => '首次使用 tinh？';

  @override
  String get createAccount => '创建账户';

  @override
  String get errorWrongPassword => '密码错误，请重试或重置密码。';

  @override
  String get errorAccountNotFound => '未找到使用此手机号或电子邮箱的账户。';

  @override
  String get signUpTitle => '创建您的账户';

  @override
  String get fullName => '姓名';

  @override
  String get confirmPassword => '确认密码';

  @override
  String get signUp => '注册';

  @override
  String get alreadyHaveAccount => '已有账户？';

  @override
  String get agreeToTerms => '继续即表示您同意我们的服务条款和隐私政策。';

  @override
  String get verifyPhoneTitle => '验证您的手机号';

  @override
  String otpSent(String phone) {
    return '我们已向 $phone 发送验证码。';
  }

  @override
  String get verify => '验证';

  @override
  String get resendCode => '重新发送验证码';

  @override
  String resendCodeIn(int seconds) {
    return '$seconds 秒后可重新发送';
  }

  @override
  String get resetPasswordTitle => '重置密码';

  @override
  String get resetPasswordMessage => '请输入您的手机号或电子邮箱，我们将向您发送重置密码的验证码。';

  @override
  String get sendCode => '发送验证码';

  @override
  String get newPassword => '新密码';

  @override
  String get passwordUpdated => '您的密码已更新。';

  @override
  String get deliveryTo => '配送至';

  @override
  String get changeLocation => '更改配送地址';

  @override
  String get homeHeadlineLine1 => '您所需的一切，';

  @override
  String get homeHeadlineLine2 => '今日送达。';

  @override
  String get searchHint => '搜索商品和店铺…';

  @override
  String get scanBarcode => '扫描条形码';

  @override
  String get cart => '购物车';

  @override
  String cartWithCount(int count) {
    return '购物车，$count 件商品';
  }

  @override
  String get categoryPhones => '手机';

  @override
  String get categoryAudio => '音频';

  @override
  String get categoryFashion => '服饰';

  @override
  String get categoryHome => '家居';

  @override
  String get categoryBeauty => '美妆';

  @override
  String get categoryMore => '更多';

  @override
  String get popularNearYou => '附近热门';

  @override
  String get notifications => '通知';

  @override
  String searchInCategory(String category) {
    return '在$category中搜索…';
  }

  @override
  String get filters => '筛选';

  @override
  String get promoTitle => '本周精选';

  @override
  String promoSubtitle(int percent) {
    return '精选商品低至 $percent% 折扣';
  }

  @override
  String get shopNow => '立即选购';

  @override
  String get bestSellers => '畅销商品';

  @override
  String get newArrivals => '新品上架';

  @override
  String get sortBy => '排序方式';

  @override
  String get sortPopular => '最受欢迎';

  @override
  String get sortPriceLowHigh => '价格：从低到高';

  @override
  String get sortPriceHighLow => '价格：从高到低';

  @override
  String get sortNewest => '最新';

  @override
  String get priceRange => '价格区间';

  @override
  String get clearAll => '全部清除';

  @override
  String showResults(int count) {
    return '显示 $count 个结果';
  }

  @override
  String get noResultsTitle => '未找到结果';

  @override
  String get noResultsMessage => '请尝试其他关键词或调整筛选条件。';

  @override
  String get tagNew => '新品';

  @override
  String get tagBestseller => '热销';

  @override
  String get tagInStock => '有货';

  @override
  String get tagOutOfStock => '缺货';

  @override
  String tagDiscount(int percent) {
    return '−$percent%';
  }

  @override
  String soldCount(String count) {
    return '已售 $count';
  }

  @override
  String ratingSemantics(String rating) {
    return '评分 $rating（满分 5 分）';
  }

  @override
  String reviewsCount(int count) {
    return '（$count 条评价）';
  }

  @override
  String get productDetails => '详情';

  @override
  String get color => '颜色';

  @override
  String get quantity => '数量';

  @override
  String get decreaseQuantity => '减少数量';

  @override
  String get increaseQuantity => '增加数量';

  @override
  String get addToCart => '加入购物车';

  @override
  String addToCartWithPrice(String price) {
    return '加入购物车 · $price';
  }

  @override
  String addItemToCart(String name) {
    return '将 $name 加入购物车';
  }

  @override
  String get addedToCart => '已加入购物车。';

  @override
  String get viewCart => '查看购物车';

  @override
  String get saveItem => '收藏';

  @override
  String get removeFromSaved => '取消收藏';

  @override
  String get freeDeliveryToday => '今日免费配送';

  @override
  String orderWithin(int hours) {
    return '请在 $hours 小时内下单 · 仅限金边';
  }

  @override
  String get description => '商品描述';

  @override
  String get specifications => '规格参数';

  @override
  String get reviews => '评价';

  @override
  String get writeReview => '撰写评价';

  @override
  String get outOfStockMessage => '该商品暂时缺货。';

  @override
  String get notifyMe => '到货时通知我';

  @override
  String get myCart => '我的购物车';

  @override
  String get clearCart => '清空购物车';

  @override
  String get clearCartConfirm => '您确定要清空购物车中的所有商品吗？';

  @override
  String removeItemConfirm(String name) {
    return '确定要将 $name 移出购物车吗？';
  }

  @override
  String get promoCode => '优惠码';

  @override
  String get promoInvalid => '该优惠码无效或已过期。';

  @override
  String get subtotal => '小计';

  @override
  String promoDiscount(String code) {
    return '优惠（$code）';
  }

  @override
  String get deliveryFee => '配送费';

  @override
  String get total => '合计';

  @override
  String get checkout => '去结算';

  @override
  String get cartEmptyTitle => '您的购物车是空的';

  @override
  String get cartEmptyMessage => '添加您喜欢的商品后，将在此处显示。';

  @override
  String get startShopping => '开始购物';

  @override
  String get checkoutTitle => '结算';

  @override
  String get deliverTo => '配送地址';

  @override
  String get addressLabelHome => '住宅';

  @override
  String get addressLabelWork => '公司';

  @override
  String get addressLabelOther => '其他';

  @override
  String get deliveryTime => '配送时间';

  @override
  String get deliveryNow => '立即配送';

  @override
  String get deliveryTonight => '今晚';

  @override
  String get deliveryTomorrow => '明天';

  @override
  String deliveryMinutesRange(int from, int to) {
    return '$from–$to 分钟';
  }

  @override
  String get paymentMethod => '支付方式';

  @override
  String get paymentKhqr => 'KHQR';

  @override
  String get paymentKhqrSubtitle => 'ABA、ACLEDA、Wing 或任何银行应用';

  @override
  String get paymentCash => '货到付款';

  @override
  String get paymentCashSubtitle => '以美元或瑞尔向配送员付款';

  @override
  String get paymentCard => '信用卡或借记卡';

  @override
  String get paymentCardSubtitle => 'Visa、Mastercard、银联';

  @override
  String itemsAfterPromo(int count) {
    return '$count 件商品 · 已优惠';
  }

  @override
  String get noteForRider => '给配送员的备注';

  @override
  String get noteForRiderHint => '例如：到达时请致电';

  @override
  String get placeOrder => '提交订单';

  @override
  String get scanToPay => '扫码支付';

  @override
  String get khqrInstructions => '请打开您的银行应用并扫描此 KHQR 码。';

  @override
  String paymentExpiresIn(String time) {
    return '此码将在 $time 后失效';
  }

  @override
  String get paymentSuccess => '支付成功';

  @override
  String get paymentFailed => '支付未成功，请重试。';

  @override
  String get paymentPending => '正在等待支付确认…';

  @override
  String get orderStatus => '订单状态';

  @override
  String get orderPlaced => '下单成功！';

  @override
  String orderNumberEta(String number, String eta) {
    return '订单号 #$number · 预计今日 $eta 送达';
  }

  @override
  String get stepConfirmed => '订单已确认';

  @override
  String stepPacked(String store) {
    return '已在 $store 完成打包';
  }

  @override
  String get stepOnTheWay => '配送中';

  @override
  String get stepDelivered => '已送达';

  @override
  String riderDistance(String distance) {
    return '配送员距离您 $distance 公里';
  }

  @override
  String estimatedTime(String time) {
    return '预计 $time';
  }

  @override
  String paidWith(String method) {
    return '已通过 $method 支付';
  }

  @override
  String get yourRider => '您的配送员';

  @override
  String get callRider => '联系配送员';

  @override
  String get backToHome => '返回首页';

  @override
  String get trackOnMap => '在地图上查看';

  @override
  String get cancelOrder => '取消订单';

  @override
  String get cancelOrderConfirm => '您确定要取消此订单吗？';

  @override
  String get orderCancelled => '您的订单已取消。';

  @override
  String get myOrders => '我的订单';

  @override
  String ordersActive(int count) {
    return '$count 个进行中';
  }

  @override
  String get reorder => '再次购买';

  @override
  String get rateOrder => '评价订单';

  @override
  String get ordersEmptyTitle => '暂无订单';

  @override
  String get ordersEmptyMessage => '下单后，您的订单将显示在此处。';

  @override
  String get savedTitle => '收藏';

  @override
  String savedCount(int count) {
    return '收藏 · $count';
  }

  @override
  String get filterAll => '全部';

  @override
  String get filterPriceDrops => '降价';

  @override
  String get filterBackInStock => '已到货';

  @override
  String get savedEmptyTitle => '暂无收藏';

  @override
  String get savedEmptyMessage => '点击任意商品上的爱心图标即可收藏到此处。';

  @override
  String get browseProducts => '浏览商品';

  @override
  String get profileTitle => '个人中心';

  @override
  String get editProfile => '编辑个人资料';

  @override
  String get statOrders => '订单';

  @override
  String get statSaved => '收藏';

  @override
  String get statPoints => '积分';

  @override
  String get addresses => '收货地址';

  @override
  String addressesSaved(int count) {
    return '已保存 $count 个';
  }

  @override
  String get paymentMethods => '支付方式';

  @override
  String get language => '语言';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageKhmer => 'ខ្មែរ';

  @override
  String get languageChinese => '中文';

  @override
  String get appearance => '外观';

  @override
  String get themeSystem => '跟随系统';

  @override
  String get themeLight => '浅色';

  @override
  String get themeDark => '深色';

  @override
  String get helpCenter => '帮助中心';

  @override
  String get contactUs => '联系我们';

  @override
  String get privacyPolicy => '隐私政策';

  @override
  String get termsOfService => '服务条款';

  @override
  String appVersion(String version) {
    return '版本 $version';
  }

  @override
  String get logOut => '退出登录';

  @override
  String get logOutConfirm => '您确定要退出登录吗？';

  @override
  String get deleteAccount => '注销账户';

  @override
  String get deleteAccountConfirm => '注销账户后将无法恢复，您的所有数据将被永久删除。';

  @override
  String get profileUpdated => '您的个人资料已更新。';

  @override
  String get addAddress => '添加地址';

  @override
  String get editAddress => '编辑地址';

  @override
  String get addressLabel => '地址标签';

  @override
  String get recipientName => '收件人姓名';

  @override
  String get phoneNumber => '手机号码';

  @override
  String get houseNumber => '门牌号';

  @override
  String get street => '街道';

  @override
  String get sangkatKhan => '分区 / 区';

  @override
  String get cityProvince => '城市 / 省份';

  @override
  String get setAsDefault => '设为默认地址';

  @override
  String get useCurrentLocation => '使用我当前的位置';

  @override
  String get saveAddress => '保存地址';

  @override
  String get assistantTitle => 'tinh AI';

  @override
  String get assistantSubtitle => '基于我们的商品目录作答';

  @override
  String assistantGreeting(String name) {
    return '$name，您好！请告诉我您的需求和预算，我将为您查找合适的商品。';
  }

  @override
  String get assistantInputHint => '请向 tinh AI 提问…';

  @override
  String get send => '发送';

  @override
  String get suggestionCheaper => '显示更实惠的选项';

  @override
  String get suggestionCompare => '比较两个选项';

  @override
  String get assistantTyping => 'tinh AI 正在输入…';

  @override
  String get assistantError => 'tinh AI 暂时无法回复，请重试。';

  @override
  String get assistantDisclaimer => 'AI 的回答可能存在错误，请在购买前核实商品信息。';

  @override
  String get newChat => '新对话';

  @override
  String get markAllRead => '全部标为已读';

  @override
  String get notificationsEmpty => '您暂无通知。';

  @override
  String notificationOrderShipped(String number) {
    return '您的订单 #$number 正在配送中。';
  }

  @override
  String notificationOrderDelivered(String number) {
    return '您的订单 #$number 已送达。';
  }

  @override
  String notificationPriceDrop(String name, String price) {
    return '$name 现价 $price。';
  }

  @override
  String get permissionCameraTitle => '相机权限';

  @override
  String get permissionCameraMessage => 'tinh 需要使用相机来扫描条形码和 KHQR 码。';

  @override
  String get permissionLocationTitle => '位置权限';

  @override
  String get permissionLocationMessage => 'tinh 将使用您的位置来设置配送地址并显示附近的店铺。';

  @override
  String get permissionNotificationTitle => '订单通知';

  @override
  String get permissionNotificationMessage => '请允许通知，以便我们在您的订单配送时及时通知您。';

  @override
  String get allow => '允许';

  @override
  String get notNow => '暂不';

  @override
  String get openSettings => '打开设置';
}
