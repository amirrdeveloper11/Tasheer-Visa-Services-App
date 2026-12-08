import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
  ];

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'TASHEER'**
  String get appName;

  /// No description provided for @tagline.
  ///
  /// In en, this message translates to:
  /// **'Saudi Visa Services'**
  String get tagline;

  /// No description provided for @demoAppDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'DEMO APPLICATION — NOT CONNECTED TO TASHEER OFFICIAL SYSTEMS'**
  String get demoAppDisclaimer;

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get navSettings;

  /// No description provided for @homeCatalogueTitle.
  ///
  /// In en, this message translates to:
  /// **'Saudi visa categories'**
  String get homeCatalogueTitle;

  /// No description provided for @homeCatalogueNote.
  ///
  /// In en, this message translates to:
  /// **'National KSA Visa portal catalogue. This is not a list of what is available at the Damascus center.'**
  String get homeCatalogueNote;

  /// No description provided for @availabilityNotConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Damascus availability: not confirmed in public sources'**
  String get availabilityNotConfirmed;

  /// No description provided for @provenanceKsaVisa.
  ///
  /// In en, this message translates to:
  /// **'KSA Visa national portal'**
  String get provenanceKsaVisa;

  /// No description provided for @provenanceDemoOnly.
  ///
  /// In en, this message translates to:
  /// **'Demo only'**
  String get provenanceDemoOnly;

  /// No description provided for @sourceCheckedOn.
  ///
  /// In en, this message translates to:
  /// **'Checked {date}'**
  String sourceCheckedOn(String date);

  /// No description provided for @settingsLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settingsLanguage;

  /// No description provided for @settingsTheme.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get settingsTheme;

  /// No description provided for @languageArabic.
  ///
  /// In en, this message translates to:
  /// **'العربية'**
  String get languageArabic;

  /// No description provided for @languageEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// No description provided for @themeSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get themeSystem;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// No description provided for @skip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skip;

  /// No description provided for @continueLabel.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueLabel;

  /// No description provided for @getStarted.
  ///
  /// In en, this message translates to:
  /// **'Get started'**
  String get getStarted;

  /// No description provided for @onboardingTitle1.
  ///
  /// In en, this message translates to:
  /// **'Discover visa services'**
  String get onboardingTitle1;

  /// No description provided for @onboardingBody1.
  ///
  /// In en, this message translates to:
  /// **'Browse the Saudi visa categories published on the national portal.'**
  String get onboardingBody1;

  /// No description provided for @onboardingTitle2.
  ///
  /// In en, this message translates to:
  /// **'Understand the requirements'**
  String get onboardingTitle2;

  /// No description provided for @onboardingBody2.
  ///
  /// In en, this message translates to:
  /// **'See what each service needs and track your documents with a checklist.'**
  String get onboardingBody2;

  /// No description provided for @onboardingTitle3.
  ///
  /// In en, this message translates to:
  /// **'Find a service center'**
  String get onboardingTitle3;

  /// No description provided for @onboardingBody3.
  ///
  /// In en, this message translates to:
  /// **'Review center information, clearly separating confirmed facts from demo entries.'**
  String get onboardingBody3;

  /// No description provided for @onboardingTitle4.
  ///
  /// In en, this message translates to:
  /// **'Book and manage appointments'**
  String get onboardingTitle4;

  /// No description provided for @onboardingBody4.
  ///
  /// In en, this message translates to:
  /// **'Try a simulated booking flow. Nothing is sent to Tasheer.'**
  String get onboardingBody4;

  /// No description provided for @onboardingPageOf.
  ///
  /// In en, this message translates to:
  /// **'Page {current} of {total}'**
  String onboardingPageOf(int current, int total);

  /// No description provided for @navCenters.
  ///
  /// In en, this message translates to:
  /// **'Centers'**
  String get navCenters;

  /// No description provided for @navRequirements.
  ///
  /// In en, this message translates to:
  /// **'Requirements'**
  String get navRequirements;

  /// No description provided for @searchHint.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get searchHint;

  /// No description provided for @noResults.
  ///
  /// In en, this message translates to:
  /// **'No results found'**
  String get noResults;

  /// No description provided for @notPubliclyConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Not publicly confirmed'**
  String get notPubliclyConfirmed;

  /// No description provided for @demoCenterNote.
  ///
  /// In en, this message translates to:
  /// **'Demo representation of the reported center. Not connected to the center.'**
  String get demoCenterNote;

  /// No description provided for @centerNotFound.
  ///
  /// In en, this message translates to:
  /// **'Center not found'**
  String get centerNotFound;

  /// No description provided for @centerReportedName.
  ///
  /// In en, this message translates to:
  /// **'Reported name'**
  String get centerReportedName;

  /// No description provided for @centerLocation.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get centerLocation;

  /// No description provided for @districtLevelOnly.
  ///
  /// In en, this message translates to:
  /// **'District-level location only; detailed address not published in the reviewed official sources.'**
  String get districtLevelOnly;

  /// No description provided for @centerStreetAddress.
  ///
  /// In en, this message translates to:
  /// **'Street address'**
  String get centerStreetAddress;

  /// No description provided for @centerPhone.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get centerPhone;

  /// No description provided for @centerEmail.
  ///
  /// In en, this message translates to:
  /// **'Branch email'**
  String get centerEmail;

  /// No description provided for @centerHours.
  ///
  /// In en, this message translates to:
  /// **'Working hours'**
  String get centerHours;

  /// No description provided for @centerServices.
  ///
  /// In en, this message translates to:
  /// **'Service availability'**
  String get centerServices;

  /// No description provided for @generalContact.
  ///
  /// In en, this message translates to:
  /// **'General Tasheer contact'**
  String get generalContact;

  /// No description provided for @generalContactNote.
  ///
  /// In en, this message translates to:
  /// **'General Tasheer contact — not a verified local branch contact'**
  String get generalContactNote;

  /// No description provided for @sourcesTitle.
  ///
  /// In en, this message translates to:
  /// **'Sources'**
  String get sourcesTitle;

  /// No description provided for @limitationsLabel.
  ///
  /// In en, this message translates to:
  /// **'Limitations'**
  String get limitationsLabel;

  /// No description provided for @scopeCompanyWide.
  ///
  /// In en, this message translates to:
  /// **'Company-wide'**
  String get scopeCompanyWide;

  /// No description provided for @scopeNational.
  ///
  /// In en, this message translates to:
  /// **'National platform'**
  String get scopeNational;

  /// No description provided for @scopeMofa.
  ///
  /// In en, this message translates to:
  /// **'MOFA service'**
  String get scopeMofa;

  /// No description provided for @scopeDamascus.
  ///
  /// In en, this message translates to:
  /// **'Damascus center'**
  String get scopeDamascus;

  /// No description provided for @provenanceTasheer.
  ///
  /// In en, this message translates to:
  /// **'Tasheer publication'**
  String get provenanceTasheer;

  /// No description provided for @provenanceMofa.
  ///
  /// In en, this message translates to:
  /// **'MOFA requirement'**
  String get provenanceMofa;

  /// No description provided for @provenanceSana.
  ///
  /// In en, this message translates to:
  /// **'SANA report'**
  String get provenanceSana;

  /// No description provided for @requirementsDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Illustrative guidance — confirm the current requirements for your exact case through KSA Visa / MOFA and the relevant Tasheer center'**
  String get requirementsDisclaimer;

  /// No description provided for @requirementsNotFound.
  ///
  /// In en, this message translates to:
  /// **'Requirement set not found'**
  String get requirementsNotFound;

  /// No description provided for @preparedProgress.
  ///
  /// In en, this message translates to:
  /// **'{done} of {total} prepared'**
  String preparedProgress(int done, int total);

  /// No description provided for @warningsTitle.
  ///
  /// In en, this message translates to:
  /// **'Important notes'**
  String get warningsTitle;

  /// No description provided for @evidenceOfficial.
  ///
  /// In en, this message translates to:
  /// **'Officially published'**
  String get evidenceOfficial;

  /// No description provided for @evidenceFormField.
  ///
  /// In en, this message translates to:
  /// **'Common information field'**
  String get evidenceFormField;

  /// No description provided for @evidenceIllustrative.
  ///
  /// In en, this message translates to:
  /// **'May be requested'**
  String get evidenceIllustrative;

  /// No description provided for @evidenceConfirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm with the official channel'**
  String get evidenceConfirm;

  /// No description provided for @aboutTitle.
  ///
  /// In en, this message translates to:
  /// **'About TASHEER demo'**
  String get aboutTitle;

  /// No description provided for @aboutBody.
  ///
  /// In en, this message translates to:
  /// **'This is an independent demo prototype of a visa-services app, built for a management proposal. It is not an official Tasheer application and is not connected to Tasheer, KSA Visa, MOFA or any other system. All bookings, applications, tracking results and fees are local simulations. Official information shown carries its source and check date; anything else is labelled demo or not publicly confirmed.'**
  String get aboutBody;

  /// No description provided for @privacyTitle.
  ///
  /// In en, this message translates to:
  /// **'Privacy information'**
  String get privacyTitle;

  /// No description provided for @privacyBody.
  ///
  /// In en, this message translates to:
  /// **'The app works offline. Everything you enter stays on this device in local storage and is never transmitted. Use sample data only, and do not enter real passport or payment details. You can erase all stored demo data at any time from Settings.'**
  String get privacyBody;

  /// No description provided for @appVersion.
  ///
  /// In en, this message translates to:
  /// **'Version {version}'**
  String appVersion(String version);

  /// No description provided for @addFamilyMember.
  ///
  /// In en, this message translates to:
  /// **'Add family member'**
  String get addFamilyMember;

  /// No description provided for @applicantCount.
  ///
  /// In en, this message translates to:
  /// **'Applicants: {count}'**
  String applicantCount(int count);

  /// No description provided for @applicantsLabel.
  ///
  /// In en, this message translates to:
  /// **'Applicants'**
  String get applicantsLabel;

  /// No description provided for @appointmentDetails.
  ///
  /// In en, this message translates to:
  /// **'Appointment details'**
  String get appointmentDetails;

  /// No description provided for @appointmentNotFound.
  ///
  /// In en, this message translates to:
  /// **'Appointment not found'**
  String get appointmentNotFound;

  /// No description provided for @availabilityLabel.
  ///
  /// In en, this message translates to:
  /// **'Availability at Damascus'**
  String get availabilityLabel;

  /// No description provided for @availabilityUnverified.
  ///
  /// In en, this message translates to:
  /// **'Damascus availability: not confirmed'**
  String get availabilityUnverified;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @bookButton.
  ///
  /// In en, this message translates to:
  /// **'Book appointment'**
  String get bookButton;

  /// No description provided for @bookingAvailabilityWarning.
  ///
  /// In en, this message translates to:
  /// **'This is a demonstration. Actual availability of any service at the Damascus center must be confirmed with the official channel.'**
  String get bookingAvailabilityWarning;

  /// No description provided for @bookingDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'DEMO BOOKING — NOT SUBMITTED TO TASHEER'**
  String get bookingDisclaimer;

  /// No description provided for @bookingReference.
  ///
  /// In en, this message translates to:
  /// **'Booking reference'**
  String get bookingReference;

  /// No description provided for @bookingStepOf.
  ///
  /// In en, this message translates to:
  /// **'Step {current} of {total}'**
  String bookingStepOf(int current, int total);

  /// No description provided for @bookingTitle.
  ///
  /// In en, this message translates to:
  /// **'Book appointment (demo)'**
  String get bookingTitle;

  /// No description provided for @calendarNote.
  ///
  /// In en, this message translates to:
  /// **'Simulated availability for the next 30 days — not the real Tasheer schedule.'**
  String get calendarNote;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @cancelAppointmentTitle.
  ///
  /// In en, this message translates to:
  /// **'Cancel appointment'**
  String get cancelAppointmentTitle;

  /// No description provided for @cancelAppointmentBody.
  ///
  /// In en, this message translates to:
  /// **'This demo appointment will be marked as cancelled and its slot released. This cannot be undone.'**
  String get cancelAppointmentBody;

  /// No description provided for @cancelAppointmentConfirm.
  ///
  /// In en, this message translates to:
  /// **'Yes, cancel'**
  String get cancelAppointmentConfirm;

  /// No description provided for @keep.
  ///
  /// In en, this message translates to:
  /// **'Keep'**
  String get keep;

  /// No description provided for @categoryLabel.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get categoryLabel;

  /// No description provided for @categoryNormal.
  ///
  /// In en, this message translates to:
  /// **'Normal'**
  String get categoryNormal;

  /// No description provided for @categoryVip.
  ///
  /// In en, this message translates to:
  /// **'VIP / Lounge (demo)'**
  String get categoryVip;

  /// No description provided for @categoryNote.
  ///
  /// In en, this message translates to:
  /// **'Demo options only — no real service levels are implied.'**
  String get categoryNote;

  /// No description provided for @centerLabel.
  ///
  /// In en, this message translates to:
  /// **'Center'**
  String get centerLabel;

  /// No description provided for @collectCollected.
  ///
  /// In en, this message translates to:
  /// **'Collected'**
  String get collectCollected;

  /// No description provided for @collectConfirmAction.
  ///
  /// In en, this message translates to:
  /// **'Confirm collection'**
  String get collectConfirmAction;

  /// No description provided for @collectConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'Mark this demo passport as collected? Nothing is sent anywhere.'**
  String get collectConfirmBody;

  /// No description provided for @collectConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Confirm collection'**
  String get collectConfirmTitle;

  /// No description provided for @collectNotReady.
  ///
  /// In en, this message translates to:
  /// **'Not ready yet'**
  String get collectNotReady;

  /// No description provided for @collectReady.
  ///
  /// In en, this message translates to:
  /// **'Ready for collection'**
  String get collectReady;

  /// No description provided for @collectionDate.
  ///
  /// In en, this message translates to:
  /// **'Collection date'**
  String get collectionDate;

  /// No description provided for @confirmBooking.
  ///
  /// In en, this message translates to:
  /// **'Confirm demo booking'**
  String get confirmBooking;

  /// No description provided for @confirmedTitle.
  ///
  /// In en, this message translates to:
  /// **'Demo booking saved locally'**
  String get confirmedTitle;

  /// No description provided for @dateLabel.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get dateLabel;

  /// No description provided for @demoUnits.
  ///
  /// In en, this message translates to:
  /// **'{amount} demo units'**
  String demoUnits(int amount);

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @editProfile.
  ///
  /// In en, this message translates to:
  /// **'Edit profile'**
  String get editProfile;

  /// No description provided for @errDateRequired.
  ///
  /// In en, this message translates to:
  /// **'Select a date'**
  String get errDateRequired;

  /// No description provided for @errEmail.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email address'**
  String get errEmail;

  /// No description provided for @errExpiryBeforeIssue.
  ///
  /// In en, this message translates to:
  /// **'Expiry date must be after the issue date'**
  String get errExpiryBeforeIssue;

  /// No description provided for @errFutureDate.
  ///
  /// In en, this message translates to:
  /// **'Date cannot be in the future'**
  String get errFutureDate;

  /// No description provided for @errId.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid ID number (digits only)'**
  String get errId;

  /// No description provided for @errPassportExpired.
  ///
  /// In en, this message translates to:
  /// **'Passport expiry date must be in the future'**
  String get errPassportExpired;

  /// No description provided for @errPassportNumber.
  ///
  /// In en, this message translates to:
  /// **'Passport number must be 6–12 letters or digits'**
  String get errPassportNumber;

  /// No description provided for @errPhone.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid phone number'**
  String get errPhone;

  /// No description provided for @errRequired.
  ///
  /// In en, this message translates to:
  /// **'This field is required'**
  String get errRequired;

  /// No description provided for @errTooShort.
  ///
  /// In en, this message translates to:
  /// **'Please write at least 10 characters'**
  String get errTooShort;

  /// No description provided for @extrasLabel.
  ///
  /// In en, this message translates to:
  /// **'Additional services'**
  String get extrasLabel;

  /// No description provided for @extrasNote.
  ///
  /// In en, this message translates to:
  /// **'Fees are shown in DEMO UNITS — not USD or SAR, not official, and no payment is taken.'**
  String get extrasNote;

  /// No description provided for @familyIntro.
  ///
  /// In en, this message translates to:
  /// **'Add family members who will apply with you (optional).'**
  String get familyIntro;

  /// No description provided for @feeBreakdownTitle.
  ///
  /// In en, this message translates to:
  /// **'Fee breakdown (demo)'**
  String get feeBreakdownTitle;

  /// No description provided for @feeTotal.
  ///
  /// In en, this message translates to:
  /// **'Total (demo units)'**
  String get feeTotal;

  /// No description provided for @feesTitle.
  ///
  /// In en, this message translates to:
  /// **'Fees and payment'**
  String get feesTitle;

  /// No description provided for @fieldAddress.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get fieldAddress;

  /// No description provided for @fieldAuthority.
  ///
  /// In en, this message translates to:
  /// **'Issuing authority'**
  String get fieldAuthority;

  /// No description provided for @fieldAuthorization.
  ///
  /// In en, this message translates to:
  /// **'Authorization reference (optional)'**
  String get fieldAuthorization;

  /// No description provided for @fieldDob.
  ///
  /// In en, this message translates to:
  /// **'Date of birth'**
  String get fieldDob;

  /// No description provided for @fieldEmail.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get fieldEmail;

  /// No description provided for @fieldExpiryDate.
  ///
  /// In en, this message translates to:
  /// **'Expiry date'**
  String get fieldExpiryDate;

  /// No description provided for @fieldFullName.
  ///
  /// In en, this message translates to:
  /// **'Full name'**
  String get fieldFullName;

  /// No description provided for @fieldGender.
  ///
  /// In en, this message translates to:
  /// **'Gender'**
  String get fieldGender;

  /// No description provided for @fieldInvitation.
  ///
  /// In en, this message translates to:
  /// **'Invitation number (optional)'**
  String get fieldInvitation;

  /// No description provided for @fieldIssueDate.
  ///
  /// In en, this message translates to:
  /// **'Issue date'**
  String get fieldIssueDate;

  /// No description provided for @fieldMarital.
  ///
  /// In en, this message translates to:
  /// **'Marital status'**
  String get fieldMarital;

  /// No description provided for @fieldMobile.
  ///
  /// In en, this message translates to:
  /// **'Mobile number'**
  String get fieldMobile;

  /// No description provided for @fieldNationality.
  ///
  /// In en, this message translates to:
  /// **'Nationality'**
  String get fieldNationality;

  /// No description provided for @fieldOccupation.
  ///
  /// In en, this message translates to:
  /// **'Occupation'**
  String get fieldOccupation;

  /// No description provided for @fieldPassportNumber.
  ///
  /// In en, this message translates to:
  /// **'Passport number'**
  String get fieldPassportNumber;

  /// No description provided for @fieldPassportType.
  ///
  /// In en, this message translates to:
  /// **'Passport type'**
  String get fieldPassportType;

  /// No description provided for @fieldSponsorId.
  ///
  /// In en, this message translates to:
  /// **'Sponsor ID / Iqama number'**
  String get fieldSponsorId;

  /// No description provided for @fieldSponsorName.
  ///
  /// In en, this message translates to:
  /// **'Sponsor name'**
  String get fieldSponsorName;

  /// No description provided for @genderFemale.
  ///
  /// In en, this message translates to:
  /// **'Female'**
  String get genderFemale;

  /// No description provided for @genderMale.
  ///
  /// In en, this message translates to:
  /// **'Male'**
  String get genderMale;

  /// No description provided for @helpfulInfoTitle.
  ///
  /// In en, this message translates to:
  /// **'Helpful information'**
  String get helpfulInfoTitle;

  /// No description provided for @helpfulInfoBody.
  ///
  /// In en, this message translates to:
  /// **'Review the requirements and official-source notes before booking. Open notifications for demo updates.'**
  String get helpfulInfoBody;

  /// No description provided for @historyTitle.
  ///
  /// In en, this message translates to:
  /// **'Status history'**
  String get historyTitle;

  /// No description provided for @homeWelcome.
  ///
  /// In en, this message translates to:
  /// **'Welcome, {name}'**
  String homeWelcome(String name);

  /// No description provided for @inquiryApplicationRef.
  ///
  /// In en, this message translates to:
  /// **'Application reference (optional)'**
  String get inquiryApplicationRef;

  /// No description provided for @inquiryBooking.
  ///
  /// In en, this message translates to:
  /// **'Booking'**
  String get inquiryBooking;

  /// No description provided for @inquiryCategory.
  ///
  /// In en, this message translates to:
  /// **'Inquiry category'**
  String get inquiryCategory;

  /// No description provided for @inquiryDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'DEMO — your inquiry is stored on this device only and is not sent to Tasheer.'**
  String get inquiryDisclaimer;

  /// No description provided for @inquiryGeneral.
  ///
  /// In en, this message translates to:
  /// **'General'**
  String get inquiryGeneral;

  /// No description provided for @inquiryMessage.
  ///
  /// In en, this message translates to:
  /// **'Message'**
  String get inquiryMessage;

  /// No description provided for @inquiryNew.
  ///
  /// In en, this message translates to:
  /// **'New inquiry'**
  String get inquiryNew;

  /// No description provided for @inquiryOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get inquiryOther;

  /// No description provided for @inquiryReference.
  ///
  /// In en, this message translates to:
  /// **'Reference'**
  String get inquiryReference;

  /// No description provided for @inquiryRequirements.
  ///
  /// In en, this message translates to:
  /// **'Requirements'**
  String get inquiryRequirements;

  /// No description provided for @inquirySent.
  ///
  /// In en, this message translates to:
  /// **'Demo inquiry saved locally'**
  String get inquirySent;

  /// No description provided for @inquirySubmit.
  ///
  /// In en, this message translates to:
  /// **'Submit inquiry'**
  String get inquirySubmit;

  /// No description provided for @inquiryTitle.
  ///
  /// In en, this message translates to:
  /// **'Visa inquiry'**
  String get inquiryTitle;

  /// No description provided for @inquiryTracking.
  ///
  /// In en, this message translates to:
  /// **'Tracking'**
  String get inquiryTracking;

  /// No description provided for @lastUpdate.
  ///
  /// In en, this message translates to:
  /// **'Last update'**
  String get lastUpdate;

  /// No description provided for @logoutReset.
  ///
  /// In en, this message translates to:
  /// **'Log out / reset demo'**
  String get logoutReset;

  /// No description provided for @maritalDivorced.
  ///
  /// In en, this message translates to:
  /// **'Divorced'**
  String get maritalDivorced;

  /// No description provided for @maritalMarried.
  ///
  /// In en, this message translates to:
  /// **'Married'**
  String get maritalMarried;

  /// No description provided for @maritalSingle.
  ///
  /// In en, this message translates to:
  /// **'Single'**
  String get maritalSingle;

  /// No description provided for @maritalWidowed.
  ///
  /// In en, this message translates to:
  /// **'Widowed'**
  String get maritalWidowed;

  /// No description provided for @markAllRead.
  ///
  /// In en, this message translates to:
  /// **'Mark all as read'**
  String get markAllRead;

  /// No description provided for @myApplications.
  ///
  /// In en, this message translates to:
  /// **'My applications'**
  String get myApplications;

  /// No description provided for @myAppointments.
  ///
  /// In en, this message translates to:
  /// **'My appointments'**
  String get myAppointments;

  /// No description provided for @navAppointments.
  ///
  /// In en, this message translates to:
  /// **'Appointments'**
  String get navAppointments;

  /// No description provided for @navProfile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get navProfile;

  /// No description provided for @nearestCenter.
  ///
  /// In en, this message translates to:
  /// **'Service center'**
  String get nearestCenter;

  /// No description provided for @noAppointments.
  ///
  /// In en, this message translates to:
  /// **'No appointments here yet'**
  String get noAppointments;

  /// No description provided for @noDedicatedRequirements.
  ///
  /// In en, this message translates to:
  /// **'No dedicated sourced requirement set exists for this service; the general form-fields set is shown.'**
  String get noDedicatedRequirements;

  /// No description provided for @noFees.
  ///
  /// In en, this message translates to:
  /// **'No bookings yet — fees appear after a demo booking.'**
  String get noFees;

  /// No description provided for @noNotifications.
  ///
  /// In en, this message translates to:
  /// **'No notifications'**
  String get noNotifications;

  /// No description provided for @noSlotSelected.
  ///
  /// In en, this message translates to:
  /// **'Select a time'**
  String get noSlotSelected;

  /// No description provided for @noneLabel.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get noneLabel;

  /// No description provided for @notificationsTitle.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notificationsTitle;

  /// No description provided for @officialFeeLabel.
  ///
  /// In en, this message translates to:
  /// **'Official fee'**
  String get officialFeeLabel;

  /// No description provided for @officialFeesNote.
  ///
  /// In en, this message translates to:
  /// **'Official Tasheer fees are not publicly confirmed; amounts below are demo values only.'**
  String get officialFeesNote;

  /// No description provided for @passportDiplomatic.
  ///
  /// In en, this message translates to:
  /// **'Diplomatic'**
  String get passportDiplomatic;

  /// No description provided for @passportDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'DEMO — passport collection records are simulated.'**
  String get passportDisclaimer;

  /// No description provided for @passportOrdinary.
  ///
  /// In en, this message translates to:
  /// **'Ordinary'**
  String get passportOrdinary;

  /// No description provided for @passportOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get passportOther;

  /// No description provided for @passportSpecial.
  ///
  /// In en, this message translates to:
  /// **'Special'**
  String get passportSpecial;

  /// No description provided for @passportTitle.
  ///
  /// In en, this message translates to:
  /// **'Passport collection'**
  String get passportTitle;

  /// No description provided for @payDemoAction.
  ///
  /// In en, this message translates to:
  /// **'Simulate payment'**
  String get payDemoAction;

  /// No description provided for @payDemoBody.
  ///
  /// In en, this message translates to:
  /// **'This only marks the booking as paid inside the demo. No payment is processed and no card details are collected.'**
  String get payDemoBody;

  /// No description provided for @payDemoTitle.
  ///
  /// In en, this message translates to:
  /// **'Simulated payment'**
  String get payDemoTitle;

  /// No description provided for @paymentPaid.
  ///
  /// In en, this message translates to:
  /// **'Paid (simulated)'**
  String get paymentPaid;

  /// No description provided for @paymentUnpaid.
  ///
  /// In en, this message translates to:
  /// **'Unpaid (demo)'**
  String get paymentUnpaid;

  /// No description provided for @previousLabel.
  ///
  /// In en, this message translates to:
  /// **'Previous'**
  String get previousLabel;

  /// No description provided for @primaryApplicant.
  ///
  /// In en, this message translates to:
  /// **'Primary applicant'**
  String get primaryApplicant;

  /// No description provided for @processingLabel.
  ///
  /// In en, this message translates to:
  /// **'Processing time'**
  String get processingLabel;

  /// No description provided for @qrNote.
  ///
  /// In en, this message translates to:
  /// **'The QR code contains only the demo booking reference.'**
  String get qrNote;

  /// No description provided for @relatedServices.
  ///
  /// In en, this message translates to:
  /// **'Related services'**
  String get relatedServices;

  /// No description provided for @remove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get remove;

  /// No description provided for @rescheduleConfirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm new time'**
  String get rescheduleConfirm;

  /// No description provided for @rescheduleTitle.
  ///
  /// In en, this message translates to:
  /// **'Reschedule'**
  String get rescheduleTitle;

  /// No description provided for @rescheduledMessage.
  ///
  /// In en, this message translates to:
  /// **'Appointment rescheduled'**
  String get rescheduledMessage;

  /// No description provided for @resetAction.
  ///
  /// In en, this message translates to:
  /// **'Erase data'**
  String get resetAction;

  /// No description provided for @resetBody.
  ///
  /// In en, this message translates to:
  /// **'All demo data on this device — bookings, checklist, notifications, profile and settings — will be erased and the app restarted.'**
  String get resetBody;

  /// No description provided for @resetTitle.
  ///
  /// In en, this message translates to:
  /// **'Clear demo data'**
  String get resetTitle;

  /// No description provided for @reviewTerms.
  ///
  /// In en, this message translates to:
  /// **'I understand this is a local demo and nothing is submitted to Tasheer'**
  String get reviewTerms;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @serviceLabel.
  ///
  /// In en, this message translates to:
  /// **'Service'**
  String get serviceLabel;

  /// No description provided for @slotFullyBooked.
  ///
  /// In en, this message translates to:
  /// **'Fully booked'**
  String get slotFullyBooked;

  /// No description provided for @slotSeatsLeft.
  ///
  /// In en, this message translates to:
  /// **'{count} left'**
  String slotSeatsLeft(int count);

  /// No description provided for @slotUnavailableError.
  ///
  /// In en, this message translates to:
  /// **'This time slot is no longer available. Please choose another.'**
  String get slotUnavailableError;

  /// No description provided for @sponsorLabel.
  ///
  /// In en, this message translates to:
  /// **'Sponsor'**
  String get sponsorLabel;

  /// No description provided for @sponsorOptionalNote.
  ///
  /// In en, this message translates to:
  /// **'No sponsor details are required for this demo service. You may enter an optional authorization reference.'**
  String get sponsorOptionalNote;

  /// No description provided for @statusCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get statusCancelled;

  /// No description provided for @statusCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get statusCompleted;

  /// No description provided for @statusConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Confirmed (demo)'**
  String get statusConfirmed;

  /// No description provided for @statusPending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get statusPending;

  /// No description provided for @statusRescheduled.
  ///
  /// In en, this message translates to:
  /// **'Rescheduled'**
  String get statusRescheduled;

  /// No description provided for @stepApplicant.
  ///
  /// In en, this message translates to:
  /// **'Applicant information'**
  String get stepApplicant;

  /// No description provided for @stepCalendar.
  ///
  /// In en, this message translates to:
  /// **'Date and time'**
  String get stepCalendar;

  /// No description provided for @stepCategory.
  ///
  /// In en, this message translates to:
  /// **'Appointment category'**
  String get stepCategory;

  /// No description provided for @stepCenter.
  ///
  /// In en, this message translates to:
  /// **'Service center'**
  String get stepCenter;

  /// No description provided for @stepConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Confirmation'**
  String get stepConfirmation;

  /// No description provided for @stepExtras.
  ///
  /// In en, this message translates to:
  /// **'Additional services'**
  String get stepExtras;

  /// No description provided for @stepFamily.
  ///
  /// In en, this message translates to:
  /// **'Family members'**
  String get stepFamily;

  /// No description provided for @stepPassport.
  ///
  /// In en, this message translates to:
  /// **'Passport details'**
  String get stepPassport;

  /// No description provided for @stepReview.
  ///
  /// In en, this message translates to:
  /// **'Review'**
  String get stepReview;

  /// No description provided for @stepService.
  ///
  /// In en, this message translates to:
  /// **'Visa service'**
  String get stepService;

  /// No description provided for @stepSponsor.
  ///
  /// In en, this message translates to:
  /// **'Sponsor information'**
  String get stepSponsor;

  /// No description provided for @submittedOn.
  ///
  /// In en, this message translates to:
  /// **'Submitted'**
  String get submittedOn;

  /// No description provided for @timeLabel.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get timeLabel;

  /// No description provided for @timelineTitle.
  ///
  /// In en, this message translates to:
  /// **'Status timeline'**
  String get timelineTitle;

  /// No description provided for @trackApproved.
  ///
  /// In en, this message translates to:
  /// **'Approved (demo)'**
  String get trackApproved;

  /// No description provided for @trackInfoRequired.
  ///
  /// In en, this message translates to:
  /// **'Information required (demo)'**
  String get trackInfoRequired;

  /// No description provided for @trackReady.
  ///
  /// In en, this message translates to:
  /// **'Ready for collection (demo)'**
  String get trackReady;

  /// No description provided for @trackSubmitted.
  ///
  /// In en, this message translates to:
  /// **'Submitted (demo)'**
  String get trackSubmitted;

  /// No description provided for @trackUnderReview.
  ///
  /// In en, this message translates to:
  /// **'Under review (demo)'**
  String get trackUnderReview;

  /// No description provided for @trackingDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'SIMULATED TRACKING — not connected to official Tasheer systems.'**
  String get trackingDisclaimer;

  /// No description provided for @trackingNotFound.
  ///
  /// In en, this message translates to:
  /// **'No demo record found for this reference'**
  String get trackingNotFound;

  /// No description provided for @trackingReferenceLabel.
  ///
  /// In en, this message translates to:
  /// **'Demo application reference'**
  String get trackingReferenceLabel;

  /// No description provided for @trackingTitle.
  ///
  /// In en, this message translates to:
  /// **'Application tracking'**
  String get trackingTitle;

  /// No description provided for @upcomingAppointment.
  ///
  /// In en, this message translates to:
  /// **'Upcoming appointment'**
  String get upcomingAppointment;

  /// No description provided for @upcomingLabel.
  ///
  /// In en, this message translates to:
  /// **'Upcoming'**
  String get upcomingLabel;

  /// No description provided for @viewRequirements.
  ///
  /// In en, this message translates to:
  /// **'View requirements'**
  String get viewRequirements;

  /// No description provided for @promoBookTitle.
  ///
  /// In en, this message translates to:
  /// **'Book your demo appointment'**
  String get promoBookTitle;

  /// No description provided for @promoBookBody.
  ///
  /// In en, this message translates to:
  /// **'Walk through all 11 booking steps — nothing is sent to Tasheer.'**
  String get promoBookBody;

  /// No description provided for @promoBookCta.
  ///
  /// In en, this message translates to:
  /// **'Start booking'**
  String get promoBookCta;

  /// No description provided for @promoRequirementsTitle.
  ///
  /// In en, this message translates to:
  /// **'Know the requirements first'**
  String get promoRequirementsTitle;

  /// No description provided for @promoRequirementsBody.
  ///
  /// In en, this message translates to:
  /// **'Sourced rules from KSA Visa and MOFA, with a checklist you can tick off.'**
  String get promoRequirementsBody;

  /// No description provided for @promoTrackingTitle.
  ///
  /// In en, this message translates to:
  /// **'Track a demo application'**
  String get promoTrackingTitle;

  /// No description provided for @promoTrackingBody.
  ///
  /// In en, this message translates to:
  /// **'Try the sample references DEMO-APP-1001 to 1004.'**
  String get promoTrackingBody;

  /// No description provided for @promoTrackingCta.
  ///
  /// In en, this message translates to:
  /// **'Open tracking'**
  String get promoTrackingCta;

  /// No description provided for @visaCategoriesTitle.
  ///
  /// In en, this message translates to:
  /// **'Visa categories'**
  String get visaCategoriesTitle;

  /// No description provided for @servicesCount.
  ///
  /// In en, this message translates to:
  /// **'{count} services'**
  String servicesCount(int count);

  /// No description provided for @quickServicesTitle.
  ///
  /// In en, this message translates to:
  /// **'Quick services'**
  String get quickServicesTitle;

  /// No description provided for @searchResultsTitle.
  ///
  /// In en, this message translates to:
  /// **'Search results'**
  String get searchResultsTitle;

  /// No description provided for @centersSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Service centers and what is publicly confirmed'**
  String get centersSubtitle;

  /// No description provided for @requirementsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Sourced requirements with a checklist'**
  String get requirementsSubtitle;

  /// No description provided for @appointmentsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your demo bookings'**
  String get appointmentsSubtitle;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
