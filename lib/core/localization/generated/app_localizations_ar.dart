// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appName => 'تأشير';

  @override
  String get tagline => 'خدمات التأشيرات السعودية';

  @override
  String get demoAppDisclaimer =>
      'تطبيق تجريبي — غير متصل بأنظمة تأشير الرسمية';

  @override
  String get navHome => 'الرئيسية';

  @override
  String get navSettings => 'الإعدادات';

  @override
  String get homeCatalogueTitle => 'فئات التأشيرات السعودية';

  @override
  String get homeCatalogueNote =>
      'فهرس البوابة الوطنية للتأشيرات السعودية. هذه ليست قائمة بما هو متاح في مركز دمشق.';

  @override
  String get availabilityNotConfirmed =>
      'التوفر في دمشق: غير مؤكد في المصادر العامة';

  @override
  String get provenanceKsaVisa => 'البوابة الوطنية للتأشيرات السعودية';

  @override
  String get provenanceDemoOnly => 'تجريبي فقط';

  @override
  String sourceCheckedOn(String date) {
    return 'تم التحقق في $date';
  }

  @override
  String get settingsLanguage => 'اللغة';

  @override
  String get settingsTheme => 'المظهر';

  @override
  String get languageArabic => 'العربية';

  @override
  String get languageEnglish => 'English';

  @override
  String get themeSystem => 'النظام';

  @override
  String get themeLight => 'فاتح';

  @override
  String get themeDark => 'داكن';

  @override
  String get skip => 'تخطي';

  @override
  String get continueLabel => 'متابعة';

  @override
  String get getStarted => 'ابدأ الآن';

  @override
  String get onboardingTitle1 => 'اكتشف خدمات التأشيرات';

  @override
  String get onboardingBody1 =>
      'تصفح فئات التأشيرات السعودية المنشورة على البوابة الوطنية.';

  @override
  String get onboardingTitle2 => 'تعرّف على المتطلبات';

  @override
  String get onboardingBody2 =>
      'اطّلع على متطلبات كل خدمة وتابع مستنداتك بقائمة تحقق.';

  @override
  String get onboardingTitle3 => 'ابحث عن مركز خدمة';

  @override
  String get onboardingBody3 =>
      'راجع معلومات المراكز مع فصل واضح بين المعلومات المؤكدة والبيانات التجريبية.';

  @override
  String get onboardingTitle4 => 'احجز وأدر مواعيدك';

  @override
  String get onboardingBody4 =>
      'جرّب مسار حجز تجريبي. لا يتم إرسال أي شيء إلى تأشير.';

  @override
  String onboardingPageOf(int current, int total) {
    return 'الصفحة $current من $total';
  }

  @override
  String get navCenters => 'المراكز';

  @override
  String get navRequirements => 'المتطلبات';

  @override
  String get searchHint => 'بحث';

  @override
  String get noResults => 'لا توجد نتائج';

  @override
  String get notPubliclyConfirmed => 'غير مؤكد في المصادر العامة';

  @override
  String get demoCenterNote =>
      'تمثيل تجريبي للمركز المُعلن عنه. غير متصل بالمركز.';

  @override
  String get centerNotFound => 'المركز غير موجود';

  @override
  String get centerReportedName => 'الاسم المعلن';

  @override
  String get centerLocation => 'الموقع';

  @override
  String get districtLevelOnly =>
      'موقع على مستوى الحي فقط؛ لم يُنشر العنوان التفصيلي في المصادر الرسمية التي تمت مراجعتها.';

  @override
  String get centerStreetAddress => 'العنوان التفصيلي';

  @override
  String get centerPhone => 'الهاتف';

  @override
  String get centerEmail => 'البريد الإلكتروني للفرع';

  @override
  String get centerHours => 'ساعات العمل';

  @override
  String get centerServices => 'توفر الخدمات';

  @override
  String get generalContact => 'التواصل العام مع تأشير';

  @override
  String get generalContactNote =>
      'تواصل عام مع تأشير — وليس وسيلة تواصل مؤكدة للفرع المحلي';

  @override
  String get sourcesTitle => 'المصادر';

  @override
  String get limitationsLabel => 'ملاحظات وقيود';

  @override
  String get scopeCompanyWide => 'على مستوى الشركة';

  @override
  String get scopeNational => 'المنصة الوطنية';

  @override
  String get scopeMofa => 'خدمة وزارة الخارجية';

  @override
  String get scopeDamascus => 'مركز دمشق';

  @override
  String get provenanceTasheer => 'منشور من تأشير';

  @override
  String get provenanceMofa => 'متطلب وزارة الخارجية';

  @override
  String get provenanceSana => 'تقرير سانا';

  @override
  String get requirementsDisclaimer =>
      'إرشادات توضيحية — تأكد من المتطلبات الحالية لحالتك عبر منصة التأشيرات السعودية / وزارة الخارجية والمركز المعني في تأشير';

  @override
  String get requirementsNotFound => 'مجموعة المتطلبات غير موجودة';

  @override
  String preparedProgress(int done, int total) {
    return '$done من $total جاهز';
  }

  @override
  String get warningsTitle => 'ملاحظات مهمة';

  @override
  String get evidenceOfficial => 'منشور رسمياً';

  @override
  String get evidenceFormField => 'حقل معلومات شائع';

  @override
  String get evidenceIllustrative => 'قد يُطلب';

  @override
  String get evidenceConfirm => 'تأكد عبر القناة الرسمية';

  @override
  String get aboutTitle => 'حول النسخة التجريبية من تأشير';

  @override
  String get aboutBody =>
      'هذا نموذج تجريبي مستقل لتطبيق خدمات التأشيرات، أُعدّ لعرض مقترح على الإدارة. وهو ليس تطبيقاً رسمياً لتأشير وغير متصل بتأشير أو منصة التأشيرات السعودية أو وزارة الخارجية أو أي نظام آخر. جميع الحجوزات والطلبات ونتائج التتبع والرسوم محاكاة محلية. المعلومات الرسمية المعروضة تحمل مصدرها وتاريخ التحقق، وأي معلومات أخرى موسومة بأنها تجريبية أو غير مؤكدة في المصادر العامة.';

  @override
  String get privacyTitle => 'معلومات الخصوصية';

  @override
  String get privacyBody =>
      'يعمل التطبيق دون اتصال بالإنترنت. كل ما تُدخله يبقى على هذا الجهاز في التخزين المحلي ولا يُرسل إلى أي جهة. استخدم بيانات تجريبية فقط ولا تُدخل بيانات جواز أو دفع حقيقية. يمكنك مسح جميع البيانات التجريبية المخزنة في أي وقت من الإعدادات.';

  @override
  String appVersion(String version) {
    return 'الإصدار $version';
  }

  @override
  String get addFamilyMember => 'إضافة فرد من العائلة';

  @override
  String applicantCount(int count) {
    return 'عدد المتقدمين: $count';
  }

  @override
  String get applicantsLabel => 'المتقدمون';

  @override
  String get appointmentDetails => 'تفاصيل الموعد';

  @override
  String get appointmentNotFound => 'الموعد غير موجود';

  @override
  String get availabilityLabel => 'التوفر في دمشق';

  @override
  String get availabilityUnverified => 'التوفر في دمشق: غير مؤكد';

  @override
  String get back => 'رجوع';

  @override
  String get bookButton => 'احجز موعداً';

  @override
  String get bookingAvailabilityWarning =>
      'هذا عرض تجريبي. يجب التأكد من التوفر الفعلي لأي خدمة في مركز دمشق عبر القناة الرسمية.';

  @override
  String get bookingDisclaimer => 'حجز تجريبي — لم يتم إرساله إلى تأشير';

  @override
  String get bookingReference => 'مرجع الحجز';

  @override
  String bookingStepOf(int current, int total) {
    return 'الخطوة $current من $total';
  }

  @override
  String get bookingTitle => 'حجز موعد (تجريبي)';

  @override
  String get calendarNote =>
      'توفر محاكى للأيام الثلاثين القادمة — وليس جدول تأشير الفعلي.';

  @override
  String get cancel => 'إلغاء';

  @override
  String get cancelAppointmentTitle => 'إلغاء الموعد';

  @override
  String get cancelAppointmentBody =>
      'سيتم وسم هذا الموعد التجريبي كملغى وتحرير موعده. لا يمكن التراجع عن ذلك.';

  @override
  String get cancelAppointmentConfirm => 'نعم، ألغِ';

  @override
  String get keep => 'إبقاء';

  @override
  String get categoryLabel => 'الفئة';

  @override
  String get categoryNormal => 'عادي';

  @override
  String get categoryVip => 'كبار الزوار / الصالة (تجريبي)';

  @override
  String get categoryNote =>
      'خيارات تجريبية فقط — ولا تعني مستويات خدمة حقيقية.';

  @override
  String get centerLabel => 'المركز';

  @override
  String get collectCollected => 'تم الاستلام';

  @override
  String get collectConfirmAction => 'تأكيد الاستلام';

  @override
  String get collectConfirmBody =>
      'هل تريد وسم هذا الجواز التجريبي كمستلم؟ لا يتم إرسال أي شيء.';

  @override
  String get collectConfirmTitle => 'تأكيد الاستلام';

  @override
  String get collectNotReady => 'غير جاهز بعد';

  @override
  String get collectReady => 'جاهز للاستلام';

  @override
  String get collectionDate => 'تاريخ الاستلام';

  @override
  String get confirmBooking => 'تأكيد الحجز التجريبي';

  @override
  String get confirmedTitle => 'تم حفظ الحجز التجريبي محلياً';

  @override
  String get dateLabel => 'التاريخ';

  @override
  String demoUnits(int amount) {
    return '$amount وحدة تجريبية';
  }

  @override
  String get done => 'تم';

  @override
  String get edit => 'تعديل';

  @override
  String get editProfile => 'تعديل الملف الشخصي';

  @override
  String get errDateRequired => 'اختر تاريخاً';

  @override
  String get errEmail => 'أدخل بريداً إلكترونياً صحيحاً';

  @override
  String get errExpiryBeforeIssue =>
      'يجب أن يكون تاريخ الانتهاء بعد تاريخ الإصدار';

  @override
  String get errFutureDate => 'لا يمكن أن يكون التاريخ في المستقبل';

  @override
  String get errId => 'أدخل رقم هوية صحيحاً (أرقام فقط)';

  @override
  String get errPassportExpired =>
      'يجب أن يكون تاريخ انتهاء الجواز في المستقبل';

  @override
  String get errPassportNumber =>
      'يجب أن يتكون رقم الجواز من 6 إلى 12 حرفاً أو رقماً';

  @override
  String get errPhone => 'أدخل رقم هاتف صحيحاً';

  @override
  String get errRequired => 'هذا الحقل مطلوب';

  @override
  String get errTooShort => 'يرجى كتابة 10 أحرف على الأقل';

  @override
  String get extrasLabel => 'الخدمات الإضافية';

  @override
  String get extrasNote =>
      'الرسوم معروضة بوحدات تجريبية — وليست دولاراً ولا ريالاً ولا رسوماً رسمية، ولا يتم سحب أي دفعة.';

  @override
  String get familyIntro => 'أضف أفراد العائلة الذين سيتقدمون معك (اختياري).';

  @override
  String get feeBreakdownTitle => 'تفاصيل الرسوم (تجريبية)';

  @override
  String get feeTotal => 'الإجمالي (وحدات تجريبية)';

  @override
  String get feesTitle => 'الرسوم والدفع';

  @override
  String get fieldAddress => 'العنوان';

  @override
  String get fieldAuthority => 'جهة الإصدار';

  @override
  String get fieldAuthorization => 'مرجع التفويض (اختياري)';

  @override
  String get fieldDob => 'تاريخ الميلاد';

  @override
  String get fieldEmail => 'البريد الإلكتروني';

  @override
  String get fieldExpiryDate => 'تاريخ الانتهاء';

  @override
  String get fieldFullName => 'الاسم الكامل';

  @override
  String get fieldGender => 'الجنس';

  @override
  String get fieldInvitation => 'رقم الدعوة (اختياري)';

  @override
  String get fieldIssueDate => 'تاريخ الإصدار';

  @override
  String get fieldMarital => 'الحالة الاجتماعية';

  @override
  String get fieldMobile => 'رقم الجوال';

  @override
  String get fieldNationality => 'الجنسية';

  @override
  String get fieldOccupation => 'المهنة';

  @override
  String get fieldPassportNumber => 'رقم الجواز';

  @override
  String get fieldPassportType => 'نوع الجواز';

  @override
  String get fieldSponsorId => 'رقم هوية/إقامة الكفيل';

  @override
  String get fieldSponsorName => 'اسم الكفيل';

  @override
  String get genderFemale => 'أنثى';

  @override
  String get genderMale => 'ذكر';

  @override
  String get helpfulInfoTitle => 'معلومات مفيدة';

  @override
  String get helpfulInfoBody =>
      'راجع المتطلبات وملاحظات المصادر الرسمية قبل الحجز. افتح الإشعارات لمعرفة التحديثات التجريبية.';

  @override
  String get historyTitle => 'سجل الحالة';

  @override
  String homeWelcome(String name) {
    return 'مرحباً، $name';
  }

  @override
  String get inquiryApplicationRef => 'مرجع الطلب (اختياري)';

  @override
  String get inquiryBooking => 'الحجز';

  @override
  String get inquiryCategory => 'فئة الاستفسار';

  @override
  String get inquiryDisclaimer =>
      'تجريبي — يُحفظ استفسارك على هذا الجهاز فقط ولا يُرسل إلى تأشير.';

  @override
  String get inquiryGeneral => 'عام';

  @override
  String get inquiryMessage => 'الرسالة';

  @override
  String get inquiryNew => 'استفسار جديد';

  @override
  String get inquiryOther => 'أخرى';

  @override
  String get inquiryReference => 'المرجع';

  @override
  String get inquiryRequirements => 'المتطلبات';

  @override
  String get inquirySent => 'تم حفظ الاستفسار التجريبي محلياً';

  @override
  String get inquirySubmit => 'إرسال الاستفسار';

  @override
  String get inquiryTitle => 'الاستفسار عن التأشيرة';

  @override
  String get inquiryTracking => 'التتبع';

  @override
  String get lastUpdate => 'آخر تحديث';

  @override
  String get logoutReset => 'تسجيل الخروج / إعادة ضبط التجربة';

  @override
  String get maritalDivorced => 'مطلق/ة';

  @override
  String get maritalMarried => 'متزوج/ة';

  @override
  String get maritalSingle => 'أعزب/عزباء';

  @override
  String get maritalWidowed => 'أرمل/ة';

  @override
  String get markAllRead => 'تحديد الكل كمقروء';

  @override
  String get myApplications => 'طلباتي';

  @override
  String get myAppointments => 'مواعيدي';

  @override
  String get navAppointments => 'المواعيد';

  @override
  String get navProfile => 'الملف الشخصي';

  @override
  String get nearestCenter => 'مركز الخدمة';

  @override
  String get noAppointments => 'لا توجد مواعيد هنا بعد';

  @override
  String get noDedicatedRequirements =>
      'لا توجد مجموعة متطلبات موثقة خاصة بهذه الخدمة؛ تُعرض مجموعة حقول النماذج العامة.';

  @override
  String get noFees => 'لا توجد حجوزات بعد — تظهر الرسوم بعد إنشاء حجز تجريبي.';

  @override
  String get noNotifications => 'لا توجد إشعارات';

  @override
  String get noSlotSelected => 'اختر وقتاً';

  @override
  String get noneLabel => 'لا يوجد';

  @override
  String get notificationsTitle => 'الإشعارات';

  @override
  String get officialFeeLabel => 'الرسوم الرسمية';

  @override
  String get officialFeesNote =>
      'رسوم تأشير الرسمية غير مؤكدة في المصادر العامة؛ المبالغ أدناه قيم تجريبية فقط.';

  @override
  String get passportDiplomatic => 'دبلوماسي';

  @override
  String get passportDisclaimer => 'تجريبي — سجلات استلام الجواز محاكاة.';

  @override
  String get passportOrdinary => 'عادي';

  @override
  String get passportOther => 'أخرى';

  @override
  String get passportSpecial => 'خاص';

  @override
  String get passportTitle => 'استلام الجواز';

  @override
  String get payDemoAction => 'محاكاة الدفع';

  @override
  String get payDemoBody =>
      'هذا يضع علامة \"مدفوع\" على الحجز داخل التجربة فقط. لا تتم أي عملية دفع ولا تُجمع بيانات بطاقة.';

  @override
  String get payDemoTitle => 'دفع محاكى';

  @override
  String get paymentPaid => 'مدفوع (محاكاة)';

  @override
  String get paymentUnpaid => 'غير مدفوع (تجريبي)';

  @override
  String get previousLabel => 'السابقة';

  @override
  String get primaryApplicant => 'المتقدم الرئيسي';

  @override
  String get processingLabel => 'مدة المعالجة';

  @override
  String get qrNote => 'يحتوي رمز QR على مرجع الحجز التجريبي فقط.';

  @override
  String get relatedServices => 'خدمات ذات صلة';

  @override
  String get remove => 'حذف';

  @override
  String get rescheduleConfirm => 'تأكيد الموعد الجديد';

  @override
  String get rescheduleTitle => 'إعادة الجدولة';

  @override
  String get rescheduledMessage => 'تمت إعادة جدولة الموعد';

  @override
  String get resetAction => 'مسح البيانات';

  @override
  String get resetBody =>
      'سيتم مسح جميع البيانات التجريبية على هذا الجهاز — الحجوزات وقائمة التحقق والإشعارات والملف الشخصي والإعدادات — وإعادة تشغيل التطبيق.';

  @override
  String get resetTitle => 'مسح البيانات التجريبية';

  @override
  String get reviewTerms =>
      'أفهم أن هذا عرض تجريبي محلي وأنه لا يتم إرسال أي شيء إلى تأشير';

  @override
  String get save => 'حفظ';

  @override
  String get serviceLabel => 'الخدمة';

  @override
  String get slotFullyBooked => 'مكتمل الحجز';

  @override
  String slotSeatsLeft(int count) {
    return 'متبقي $count';
  }

  @override
  String get slotUnavailableError =>
      'لم يعد هذا الموعد متاحاً. يرجى اختيار موعد آخر.';

  @override
  String get sponsorLabel => 'الكفيل';

  @override
  String get sponsorOptionalNote =>
      'لا تلزم بيانات الكفيل لهذه الخدمة التجريبية. يمكنك إدخال مرجع تفويض اختياري.';

  @override
  String get statusCancelled => 'ملغى';

  @override
  String get statusCompleted => 'مكتمل';

  @override
  String get statusConfirmed => 'مؤكد (تجريبي)';

  @override
  String get statusPending => 'قيد الانتظار';

  @override
  String get statusRescheduled => 'أُعيدت جدولته';

  @override
  String get stepApplicant => 'معلومات المتقدم';

  @override
  String get stepCalendar => 'التاريخ والوقت';

  @override
  String get stepCategory => 'فئة الموعد';

  @override
  String get stepCenter => 'مركز الخدمة';

  @override
  String get stepConfirmation => 'التأكيد';

  @override
  String get stepExtras => 'الخدمات الإضافية';

  @override
  String get stepFamily => 'أفراد العائلة';

  @override
  String get stepPassport => 'بيانات الجواز';

  @override
  String get stepReview => 'المراجعة';

  @override
  String get stepService => 'خدمة التأشيرة';

  @override
  String get stepSponsor => 'معلومات الكفيل';

  @override
  String get submittedOn => 'تاريخ التقديم';

  @override
  String get timeLabel => 'الوقت';

  @override
  String get timelineTitle => 'الجدول الزمني للحالة';

  @override
  String get trackApproved => 'تمت الموافقة (تجريبي)';

  @override
  String get trackInfoRequired => 'مطلوب معلومات (تجريبي)';

  @override
  String get trackReady => 'جاهز للاستلام (تجريبي)';

  @override
  String get trackSubmitted => 'تم التقديم (تجريبي)';

  @override
  String get trackUnderReview => 'قيد المراجعة (تجريبي)';

  @override
  String get trackingDisclaimer =>
      'تتبع محاكى — غير متصل بأنظمة تأشير الرسمية.';

  @override
  String get trackingNotFound => 'لا يوجد سجل تجريبي لهذا المرجع';

  @override
  String get trackingReferenceLabel => 'مرجع الطلب التجريبي';

  @override
  String get trackingTitle => 'تتبع الطلب';

  @override
  String get upcomingAppointment => 'الموعد القادم';

  @override
  String get upcomingLabel => 'القادمة';

  @override
  String get viewRequirements => 'عرض المتطلبات';

  @override
  String get promoBookTitle => 'احجز موعدك التجريبي';

  @override
  String get promoBookBody =>
      'جرّب خطوات الحجز الـ 11 — ولا يُرسل أي شيء إلى تأشير.';

  @override
  String get promoBookCta => 'ابدأ الحجز';

  @override
  String get promoRequirementsTitle => 'تعرّف على المتطلبات أولاً';

  @override
  String get promoRequirementsBody =>
      'شروط موثقة من منصة التأشيرات السعودية ووزارة الخارجية مع قائمة تحقق.';

  @override
  String get promoTrackingTitle => 'تتبع طلباً تجريبياً';

  @override
  String get promoTrackingBody =>
      'جرّب المراجع التجريبية من DEMO-APP-1001 إلى DEMO-APP-1004.';

  @override
  String get promoTrackingCta => 'افتح التتبع';

  @override
  String get visaCategoriesTitle => 'فئات التأشيرات';

  @override
  String servicesCount(int count) {
    return '$count خدمات';
  }

  @override
  String get quickServicesTitle => 'خدمات سريعة';

  @override
  String get searchResultsTitle => 'نتائج البحث';

  @override
  String get centersSubtitle => 'مراكز الخدمة وما هو مؤكد في المصادر العامة';

  @override
  String get requirementsSubtitle => 'متطلبات موثقة مع قائمة تحقق';

  @override
  String get appointmentsSubtitle => 'حجوزاتك التجريبية';
}
