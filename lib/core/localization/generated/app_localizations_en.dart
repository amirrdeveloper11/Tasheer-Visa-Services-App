// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'TASHEER';

  @override
  String get tagline => 'Saudi Visa Services';

  @override
  String get demoAppDisclaimer =>
      'DEMO APPLICATION — NOT CONNECTED TO TASHEER OFFICIAL SYSTEMS';

  @override
  String get navHome => 'Home';

  @override
  String get navSettings => 'Settings';

  @override
  String get homeCatalogueTitle => 'Saudi visa categories';

  @override
  String get homeCatalogueNote =>
      'National KSA Visa portal catalogue. This is not a list of what is available at the Damascus center.';

  @override
  String get availabilityNotConfirmed =>
      'Damascus availability: not confirmed in public sources';

  @override
  String get provenanceKsaVisa => 'KSA Visa national portal';

  @override
  String get provenanceDemoOnly => 'Demo only';

  @override
  String sourceCheckedOn(String date) {
    return 'Checked $date';
  }

  @override
  String get settingsLanguage => 'Language';

  @override
  String get settingsTheme => 'Appearance';

  @override
  String get languageArabic => 'العربية';

  @override
  String get languageEnglish => 'English';

  @override
  String get themeSystem => 'System';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get skip => 'Skip';

  @override
  String get continueLabel => 'Continue';

  @override
  String get getStarted => 'Get started';

  @override
  String get onboardingTitle1 => 'Discover visa services';

  @override
  String get onboardingBody1 =>
      'Browse the Saudi visa categories published on the national portal.';

  @override
  String get onboardingTitle2 => 'Understand the requirements';

  @override
  String get onboardingBody2 =>
      'See what each service needs and track your documents with a checklist.';

  @override
  String get onboardingTitle3 => 'Find a service center';

  @override
  String get onboardingBody3 =>
      'Review center information, clearly separating confirmed facts from demo entries.';

  @override
  String get onboardingTitle4 => 'Book and manage appointments';

  @override
  String get onboardingBody4 =>
      'Try a simulated booking flow. Nothing is sent to Tasheer.';

  @override
  String onboardingPageOf(int current, int total) {
    return 'Page $current of $total';
  }

  @override
  String get navCenters => 'Centers';

  @override
  String get navRequirements => 'Requirements';

  @override
  String get searchHint => 'Search';

  @override
  String get noResults => 'No results found';

  @override
  String get notPubliclyConfirmed => 'Not publicly confirmed';

  @override
  String get demoCenterNote =>
      'Demo representation of the reported center. Not connected to the center.';

  @override
  String get centerNotFound => 'Center not found';

  @override
  String get centerReportedName => 'Reported name';

  @override
  String get centerLocation => 'Location';

  @override
  String get districtLevelOnly =>
      'District-level location only; detailed address not published in the reviewed official sources.';

  @override
  String get centerStreetAddress => 'Street address';

  @override
  String get centerPhone => 'Phone';

  @override
  String get centerEmail => 'Branch email';

  @override
  String get centerHours => 'Working hours';

  @override
  String get centerServices => 'Service availability';

  @override
  String get generalContact => 'General Tasheer contact';

  @override
  String get generalContactNote =>
      'General Tasheer contact — not a verified local branch contact';

  @override
  String get sourcesTitle => 'Sources';

  @override
  String get limitationsLabel => 'Limitations';

  @override
  String get scopeCompanyWide => 'Company-wide';

  @override
  String get scopeNational => 'National platform';

  @override
  String get scopeMofa => 'MOFA service';

  @override
  String get scopeDamascus => 'Damascus center';

  @override
  String get provenanceTasheer => 'Tasheer publication';

  @override
  String get provenanceMofa => 'MOFA requirement';

  @override
  String get provenanceSana => 'SANA report';

  @override
  String get requirementsDisclaimer =>
      'Illustrative guidance — confirm the current requirements for your exact case through KSA Visa / MOFA and the relevant Tasheer center';

  @override
  String get requirementsNotFound => 'Requirement set not found';

  @override
  String preparedProgress(int done, int total) {
    return '$done of $total prepared';
  }

  @override
  String get warningsTitle => 'Important notes';

  @override
  String get evidenceOfficial => 'Officially published';

  @override
  String get evidenceFormField => 'Common information field';

  @override
  String get evidenceIllustrative => 'May be requested';

  @override
  String get evidenceConfirm => 'Confirm with the official channel';

  @override
  String get aboutTitle => 'About TASHEER demo';

  @override
  String get aboutBody =>
      'This is an independent demo prototype of a visa-services app, built for a management proposal. It is not an official Tasheer application and is not connected to Tasheer, KSA Visa, MOFA or any other system. All bookings, applications, tracking results and fees are local simulations. Official information shown carries its source and check date; anything else is labelled demo or not publicly confirmed.';

  @override
  String get privacyTitle => 'Privacy information';

  @override
  String get privacyBody =>
      'The app works offline. Everything you enter stays on this device in local storage and is never transmitted. Use sample data only, and do not enter real passport or payment details. You can erase all stored demo data at any time from Settings.';

  @override
  String appVersion(String version) {
    return 'Version $version';
  }

  @override
  String get addFamilyMember => 'Add family member';

  @override
  String applicantCount(int count) {
    return 'Applicants: $count';
  }

  @override
  String get applicantsLabel => 'Applicants';

  @override
  String get appointmentDetails => 'Appointment details';

  @override
  String get appointmentNotFound => 'Appointment not found';

  @override
  String get availabilityLabel => 'Availability at Damascus';

  @override
  String get availabilityUnverified => 'Damascus availability: not confirmed';

  @override
  String get back => 'Back';

  @override
  String get bookButton => 'Book appointment';

  @override
  String get bookingAvailabilityWarning =>
      'This is a demonstration. Actual availability of any service at the Damascus center must be confirmed with the official channel.';

  @override
  String get bookingDisclaimer => 'DEMO BOOKING — NOT SUBMITTED TO TASHEER';

  @override
  String get bookingReference => 'Booking reference';

  @override
  String bookingStepOf(int current, int total) {
    return 'Step $current of $total';
  }

  @override
  String get bookingTitle => 'Book appointment (demo)';

  @override
  String get calendarNote =>
      'Simulated availability for the next 30 days — not the real Tasheer schedule.';

  @override
  String get cancel => 'Cancel';

  @override
  String get cancelAppointmentTitle => 'Cancel appointment';

  @override
  String get cancelAppointmentBody =>
      'This demo appointment will be marked as cancelled and its slot released. This cannot be undone.';

  @override
  String get cancelAppointmentConfirm => 'Yes, cancel';

  @override
  String get keep => 'Keep';

  @override
  String get categoryLabel => 'Category';

  @override
  String get categoryNormal => 'Normal';

  @override
  String get categoryVip => 'VIP / Lounge (demo)';

  @override
  String get categoryNote =>
      'Demo options only — no real service levels are implied.';

  @override
  String get centerLabel => 'Center';

  @override
  String get collectCollected => 'Collected';

  @override
  String get collectConfirmAction => 'Confirm collection';

  @override
  String get collectConfirmBody =>
      'Mark this demo passport as collected? Nothing is sent anywhere.';

  @override
  String get collectConfirmTitle => 'Confirm collection';

  @override
  String get collectNotReady => 'Not ready yet';

  @override
  String get collectReady => 'Ready for collection';

  @override
  String get collectionDate => 'Collection date';

  @override
  String get confirmBooking => 'Confirm demo booking';

  @override
  String get confirmedTitle => 'Demo booking saved locally';

  @override
  String get dateLabel => 'Date';

  @override
  String demoUnits(int amount) {
    return '$amount demo units';
  }

  @override
  String get done => 'Done';

  @override
  String get edit => 'Edit';

  @override
  String get editProfile => 'Edit profile';

  @override
  String get errDateRequired => 'Select a date';

  @override
  String get errEmail => 'Enter a valid email address';

  @override
  String get errExpiryBeforeIssue => 'Expiry date must be after the issue date';

  @override
  String get errFutureDate => 'Date cannot be in the future';

  @override
  String get errId => 'Enter a valid ID number (digits only)';

  @override
  String get errPassportExpired => 'Passport expiry date must be in the future';

  @override
  String get errPassportNumber =>
      'Passport number must be 6–12 letters or digits';

  @override
  String get errPhone => 'Enter a valid phone number';

  @override
  String get errRequired => 'This field is required';

  @override
  String get errTooShort => 'Please write at least 10 characters';

  @override
  String get extrasLabel => 'Additional services';

  @override
  String get extrasNote =>
      'Fees are shown in DEMO UNITS — not USD or SAR, not official, and no payment is taken.';

  @override
  String get familyIntro =>
      'Add family members who will apply with you (optional).';

  @override
  String get feeBreakdownTitle => 'Fee breakdown (demo)';

  @override
  String get feeTotal => 'Total (demo units)';

  @override
  String get feesTitle => 'Fees and payment';

  @override
  String get fieldAddress => 'Address';

  @override
  String get fieldAuthority => 'Issuing authority';

  @override
  String get fieldAuthorization => 'Authorization reference (optional)';

  @override
  String get fieldDob => 'Date of birth';

  @override
  String get fieldEmail => 'Email';

  @override
  String get fieldExpiryDate => 'Expiry date';

  @override
  String get fieldFullName => 'Full name';

  @override
  String get fieldGender => 'Gender';

  @override
  String get fieldInvitation => 'Invitation number (optional)';

  @override
  String get fieldIssueDate => 'Issue date';

  @override
  String get fieldMarital => 'Marital status';

  @override
  String get fieldMobile => 'Mobile number';

  @override
  String get fieldNationality => 'Nationality';

  @override
  String get fieldOccupation => 'Occupation';

  @override
  String get fieldPassportNumber => 'Passport number';

  @override
  String get fieldPassportType => 'Passport type';

  @override
  String get fieldSponsorId => 'Sponsor ID / Iqama number';

  @override
  String get fieldSponsorName => 'Sponsor name';

  @override
  String get genderFemale => 'Female';

  @override
  String get genderMale => 'Male';

  @override
  String get helpfulInfoTitle => 'Helpful information';

  @override
  String get helpfulInfoBody =>
      'Review the requirements and official-source notes before booking. Open notifications for demo updates.';

  @override
  String get historyTitle => 'Status history';

  @override
  String homeWelcome(String name) {
    return 'Welcome, $name';
  }

  @override
  String get inquiryApplicationRef => 'Application reference (optional)';

  @override
  String get inquiryBooking => 'Booking';

  @override
  String get inquiryCategory => 'Inquiry category';

  @override
  String get inquiryDisclaimer =>
      'DEMO — your inquiry is stored on this device only and is not sent to Tasheer.';

  @override
  String get inquiryGeneral => 'General';

  @override
  String get inquiryMessage => 'Message';

  @override
  String get inquiryNew => 'New inquiry';

  @override
  String get inquiryOther => 'Other';

  @override
  String get inquiryReference => 'Reference';

  @override
  String get inquiryRequirements => 'Requirements';

  @override
  String get inquirySent => 'Demo inquiry saved locally';

  @override
  String get inquirySubmit => 'Submit inquiry';

  @override
  String get inquiryTitle => 'Visa inquiry';

  @override
  String get inquiryTracking => 'Tracking';

  @override
  String get lastUpdate => 'Last update';

  @override
  String get logoutReset => 'Log out / reset demo';

  @override
  String get maritalDivorced => 'Divorced';

  @override
  String get maritalMarried => 'Married';

  @override
  String get maritalSingle => 'Single';

  @override
  String get maritalWidowed => 'Widowed';

  @override
  String get markAllRead => 'Mark all as read';

  @override
  String get myApplications => 'My applications';

  @override
  String get myAppointments => 'My appointments';

  @override
  String get navAppointments => 'Appointments';

  @override
  String get navProfile => 'Profile';

  @override
  String get nearestCenter => 'Service center';

  @override
  String get noAppointments => 'No appointments here yet';

  @override
  String get noDedicatedRequirements =>
      'No dedicated sourced requirement set exists for this service; the general form-fields set is shown.';

  @override
  String get noFees => 'No bookings yet — fees appear after a demo booking.';

  @override
  String get noNotifications => 'No notifications';

  @override
  String get noSlotSelected => 'Select a time';

  @override
  String get noneLabel => 'None';

  @override
  String get notificationsTitle => 'Notifications';

  @override
  String get officialFeeLabel => 'Official fee';

  @override
  String get officialFeesNote =>
      'Official Tasheer fees are not publicly confirmed; amounts below are demo values only.';

  @override
  String get passportDiplomatic => 'Diplomatic';

  @override
  String get passportDisclaimer =>
      'DEMO — passport collection records are simulated.';

  @override
  String get passportOrdinary => 'Ordinary';

  @override
  String get passportOther => 'Other';

  @override
  String get passportSpecial => 'Special';

  @override
  String get passportTitle => 'Passport collection';

  @override
  String get payDemoAction => 'Simulate payment';

  @override
  String get payDemoBody =>
      'This only marks the booking as paid inside the demo. No payment is processed and no card details are collected.';

  @override
  String get payDemoTitle => 'Simulated payment';

  @override
  String get paymentPaid => 'Paid (simulated)';

  @override
  String get paymentUnpaid => 'Unpaid (demo)';

  @override
  String get previousLabel => 'Previous';

  @override
  String get primaryApplicant => 'Primary applicant';

  @override
  String get processingLabel => 'Processing time';

  @override
  String get qrNote => 'The QR code contains only the demo booking reference.';

  @override
  String get relatedServices => 'Related services';

  @override
  String get remove => 'Remove';

  @override
  String get rescheduleConfirm => 'Confirm new time';

  @override
  String get rescheduleTitle => 'Reschedule';

  @override
  String get rescheduledMessage => 'Appointment rescheduled';

  @override
  String get resetAction => 'Erase data';

  @override
  String get resetBody =>
      'All demo data on this device — bookings, checklist, notifications, profile and settings — will be erased and the app restarted.';

  @override
  String get resetTitle => 'Clear demo data';

  @override
  String get reviewTerms =>
      'I understand this is a local demo and nothing is submitted to Tasheer';

  @override
  String get save => 'Save';

  @override
  String get serviceLabel => 'Service';

  @override
  String get slotFullyBooked => 'Fully booked';

  @override
  String slotSeatsLeft(int count) {
    return '$count left';
  }

  @override
  String get slotUnavailableError =>
      'This time slot is no longer available. Please choose another.';

  @override
  String get sponsorLabel => 'Sponsor';

  @override
  String get sponsorOptionalNote =>
      'No sponsor details are required for this demo service. You may enter an optional authorization reference.';

  @override
  String get statusCancelled => 'Cancelled';

  @override
  String get statusCompleted => 'Completed';

  @override
  String get statusConfirmed => 'Confirmed (demo)';

  @override
  String get statusPending => 'Pending';

  @override
  String get statusRescheduled => 'Rescheduled';

  @override
  String get stepApplicant => 'Applicant information';

  @override
  String get stepCalendar => 'Date and time';

  @override
  String get stepCategory => 'Appointment category';

  @override
  String get stepCenter => 'Service center';

  @override
  String get stepConfirmation => 'Confirmation';

  @override
  String get stepExtras => 'Additional services';

  @override
  String get stepFamily => 'Family members';

  @override
  String get stepPassport => 'Passport details';

  @override
  String get stepReview => 'Review';

  @override
  String get stepService => 'Visa service';

  @override
  String get stepSponsor => 'Sponsor information';

  @override
  String get submittedOn => 'Submitted';

  @override
  String get timeLabel => 'Time';

  @override
  String get timelineTitle => 'Status timeline';

  @override
  String get trackApproved => 'Approved (demo)';

  @override
  String get trackInfoRequired => 'Information required (demo)';

  @override
  String get trackReady => 'Ready for collection (demo)';

  @override
  String get trackSubmitted => 'Submitted (demo)';

  @override
  String get trackUnderReview => 'Under review (demo)';

  @override
  String get trackingDisclaimer =>
      'SIMULATED TRACKING — not connected to official Tasheer systems.';

  @override
  String get trackingNotFound => 'No demo record found for this reference';

  @override
  String get trackingReferenceLabel => 'Demo application reference';

  @override
  String get trackingTitle => 'Application tracking';

  @override
  String get upcomingAppointment => 'Upcoming appointment';

  @override
  String get upcomingLabel => 'Upcoming';

  @override
  String get viewRequirements => 'View requirements';

  @override
  String get promoBookTitle => 'Book your demo appointment';

  @override
  String get promoBookBody =>
      'Walk through all 11 booking steps — nothing is sent to Tasheer.';

  @override
  String get promoBookCta => 'Start booking';

  @override
  String get promoRequirementsTitle => 'Know the requirements first';

  @override
  String get promoRequirementsBody =>
      'Sourced rules from KSA Visa and MOFA, with a checklist you can tick off.';

  @override
  String get promoTrackingTitle => 'Track a demo application';

  @override
  String get promoTrackingBody =>
      'Try the sample references DEMO-APP-1001 to 1004.';

  @override
  String get promoTrackingCta => 'Open tracking';

  @override
  String get visaCategoriesTitle => 'Visa categories';

  @override
  String servicesCount(int count) {
    return '$count services';
  }

  @override
  String get quickServicesTitle => 'Quick services';

  @override
  String get searchResultsTitle => 'Search results';

  @override
  String get centersSubtitle =>
      'Service centers and what is publicly confirmed';

  @override
  String get requirementsSubtitle => 'Sourced requirements with a checklist';

  @override
  String get appointmentsSubtitle => 'Your demo bookings';
}
