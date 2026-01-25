import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_vi.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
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

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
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
    Locale('en'),
    Locale('ja'),
    Locale('vi'),
    Locale('zh'),
  ];

  /// No description provided for @myName.
  ///
  /// In en, this message translates to:
  /// **'My name'**
  String get myName;

  /// No description provided for @hello.
  ///
  /// In en, this message translates to:
  /// **'Hello! 👋'**
  String get hello;

  /// No description provided for @whatToLearnToday.
  ///
  /// In en, this message translates to:
  /// **'What shall we learn today?'**
  String get whatToLearnToday;

  /// No description provided for @continueLearning.
  ///
  /// In en, this message translates to:
  /// **'Continue learning! 🚀'**
  String get continueLearning;

  /// No description provided for @dailyProgressMessage.
  ///
  /// In en, this message translates to:
  /// **'You have completed 3/5 lessons today'**
  String get dailyProgressMessage;

  /// No description provided for @continueButton.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueButton;

  /// No description provided for @quickActions.
  ///
  /// In en, this message translates to:
  /// **'Quick Actions'**
  String get quickActions;

  /// No description provided for @vocabularyCount.
  ///
  /// In en, this message translates to:
  /// **'120 words'**
  String get vocabularyCount;

  /// No description provided for @pronunciation.
  ///
  /// In en, this message translates to:
  /// **'Pronunciation'**
  String get pronunciation;

  /// No description provided for @pronunciationCount.
  ///
  /// In en, this message translates to:
  /// **'8 lessons'**
  String get pronunciationCount;

  /// No description provided for @weeklyProgress.
  ///
  /// In en, this message translates to:
  /// **'Weekly Progress'**
  String get weeklyProgress;

  /// No description provided for @weeklyProgressCount.
  ///
  /// In en, this message translates to:
  /// **'5/7 days'**
  String get weeklyProgressCount;

  /// No description provided for @learningTime.
  ///
  /// In en, this message translates to:
  /// **'Learning time: 2h 30p'**
  String get learningTime;

  /// No description provided for @goal.
  ///
  /// In en, this message translates to:
  /// **'Goal: 3h 30p'**
  String get goal;

  /// No description provided for @recentLessons.
  ///
  /// In en, this message translates to:
  /// **'Recent Lessons'**
  String get recentLessons;

  /// No description provided for @seeAll.
  ///
  /// In en, this message translates to:
  /// **'See all'**
  String get seeAll;

  /// No description provided for @unit1Greetings.
  ///
  /// In en, this message translates to:
  /// **'Unit 1: Greetings'**
  String get unit1Greetings;

  /// No description provided for @unit2Family.
  ///
  /// In en, this message translates to:
  /// **'Unit 2: Family'**
  String get unit2Family;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @learning.
  ///
  /// In en, this message translates to:
  /// **'Learning'**
  String get learning;

  /// No description provided for @practice.
  ///
  /// In en, this message translates to:
  /// **'Practice'**
  String get practice;

  /// No description provided for @game.
  ///
  /// In en, this message translates to:
  /// **'Game'**
  String get game;

  /// No description provided for @learningPage.
  ///
  /// In en, this message translates to:
  /// **'Learning'**
  String get learningPage;

  /// No description provided for @practicePage.
  ///
  /// In en, this message translates to:
  /// **'Practice'**
  String get practicePage;

  /// No description provided for @gamePage.
  ///
  /// In en, this message translates to:
  /// **'Game'**
  String get gamePage;

  /// No description provided for @profilePage.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profilePage;

  /// No description provided for @inDevelopment.
  ///
  /// In en, this message translates to:
  /// **'In development...'**
  String get inDevelopment;

  /// No description provided for @englishLearning.
  ///
  /// In en, this message translates to:
  /// **'English Learning'**
  String get englishLearning;

  /// No description provided for @easyEnglishLearning.
  ///
  /// In en, this message translates to:
  /// **'Learn English easily'**
  String get easyEnglishLearning;

  /// No description provided for @unlockPrevious.
  ///
  /// In en, this message translates to:
  /// **'Complete previous modules to unlock'**
  String get unlockPrevious;

  /// No description provided for @listening.
  ///
  /// In en, this message translates to:
  /// **'Listening'**
  String get listening;

  /// No description provided for @speaking.
  ///
  /// In en, this message translates to:
  /// **'Speaking'**
  String get speaking;

  /// No description provided for @reading.
  ///
  /// In en, this message translates to:
  /// **'Reading'**
  String get reading;

  /// No description provided for @writing.
  ///
  /// In en, this message translates to:
  /// **'Writing'**
  String get writing;

  /// Overall learning progress label
  ///
  /// In en, this message translates to:
  /// **'Overall Progress'**
  String get overallProgress;

  /// Total lessons completed label
  ///
  /// In en, this message translates to:
  /// **'Lessons'**
  String get totalLessons;

  /// Time spent learning label
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get timeSpent;

  /// Current streak label
  ///
  /// In en, this message translates to:
  /// **'Streak'**
  String get currentStreak;

  /// Current learning streak label
  ///
  /// In en, this message translates to:
  /// **'Streak'**
  String get streak;

  /// Title for skill modules section
  ///
  /// In en, this message translates to:
  /// **'Skill Modules'**
  String get skillModules;

  /// Subtitle for skill selection
  ///
  /// In en, this message translates to:
  /// **'Select a skill to practice and improve your English'**
  String get selectSkill;

  /// Status for locked skill modules
  ///
  /// In en, this message translates to:
  /// **'Locked'**
  String get locked;

  /// Completed lessons label
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get completedLessons;

  /// Description for listening skill
  ///
  /// In en, this message translates to:
  /// **'Improve comprehension through audio content'**
  String get listeningDesc;

  /// Description for speaking skill
  ///
  /// In en, this message translates to:
  /// **'Practice pronunciation and conversation'**
  String get speakingDesc;

  /// Description for reading skill
  ///
  /// In en, this message translates to:
  /// **'Enhance reading comprehension skills'**
  String get readingDesc;

  /// Description for writing skill
  ///
  /// In en, this message translates to:
  /// **'Develop writing and grammar abilities'**
  String get writingDesc;

  /// Vocabulary page title
  ///
  /// In en, this message translates to:
  /// **'Vocabulary'**
  String get vocabulary;

  /// Search vocabulary placeholder
  ///
  /// In en, this message translates to:
  /// **'Search vocabulary...'**
  String get searchVocabulary;

  /// All tab label
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get all;

  /// Favorites tab label
  ///
  /// In en, this message translates to:
  /// **'Favorites'**
  String get favorites;

  /// Retry button text
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// Try again button text
  ///
  /// In en, this message translates to:
  /// **'Try Again'**
  String get tryAgain;

  /// No description provided for @keyFeatures.
  ///
  /// In en, this message translates to:
  /// **'Key Features'**
  String get keyFeatures;

  /// No description provided for @startLearning.
  ///
  /// In en, this message translates to:
  /// **'Start Learning'**
  String get startLearning;

  /// No description provided for @continueee.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueee;

  /// No description provided for @register.
  ///
  /// In en, this message translates to:
  /// **'Register'**
  String get register;

  /// No description provided for @dontHaveAccount.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account? '**
  String get dontHaveAccount;

  /// No description provided for @alreadyHaveAccount.
  ///
  /// In en, this message translates to:
  /// **'Already have an account? '**
  String get alreadyHaveAccount;

  /// No description provided for @forgetPassword.
  ///
  /// In en, this message translates to:
  /// **'Forget Password'**
  String get forgetPassword;

  /// No description provided for @resetPassword.
  ///
  /// In en, this message translates to:
  /// **'Reset Password'**
  String get resetPassword;

  /// No description provided for @rememberMe.
  ///
  /// In en, this message translates to:
  /// **'Remember Me'**
  String get rememberMe;

  /// No description provided for @noAccountYet.
  ///
  /// In en, this message translates to:
  /// **'No account yet? '**
  String get noAccountYet;

  /// No description provided for @registerNow.
  ///
  /// In en, this message translates to:
  /// **'Register now'**
  String get registerNow;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @confirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm Password'**
  String get confirmPassword;

  /// No description provided for @fullName.
  ///
  /// In en, this message translates to:
  /// **'Full Name'**
  String get fullName;

  /// No description provided for @emailPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'example@gmail.com'**
  String get emailPlaceholder;

  /// No description provided for @passwordPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'••••••••'**
  String get passwordPlaceholder;

  /// No description provided for @namePlaceholder.
  ///
  /// In en, this message translates to:
  /// **'John Doe'**
  String get namePlaceholder;

  /// No description provided for @loginTitle.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get loginTitle;

  /// No description provided for @registerTitle.
  ///
  /// In en, this message translates to:
  /// **'Create Account'**
  String get registerTitle;

  /// No description provided for @startJourney.
  ///
  /// In en, this message translates to:
  /// **'Start your Chinese learning journey'**
  String get startJourney;

  /// No description provided for @agreeWith.
  ///
  /// In en, this message translates to:
  /// **'I agree with '**
  String get agreeWith;

  /// No description provided for @termsOfService.
  ///
  /// In en, this message translates to:
  /// **'Terms of Service'**
  String get termsOfService;

  /// No description provided for @and.
  ///
  /// In en, this message translates to:
  /// **' and '**
  String get and;

  /// No description provided for @privacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get privacyPolicy;

  /// No description provided for @alreadyHaveAccountQ.
  ///
  /// In en, this message translates to:
  /// **'Already have an account? '**
  String get alreadyHaveAccountQ;

  /// No description provided for @loginNow.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get loginNow;

  /// No description provided for @loginSuccess.
  ///
  /// In en, this message translates to:
  /// **'Login successful! Welcome {userName}'**
  String loginSuccess(String userName);

  /// No description provided for @registerSuccess.
  ///
  /// In en, this message translates to:
  /// **'Registration successful! Welcome {userName}'**
  String registerSuccess(String userName);

  /// No description provided for @pleaseFillEmail.
  ///
  /// In en, this message translates to:
  /// **'Please enter your email'**
  String get pleaseFillEmail;

  /// No description provided for @invalidEmail.
  ///
  /// In en, this message translates to:
  /// **'Invalid email format'**
  String get invalidEmail;

  /// No description provided for @pleaseFillPassword.
  ///
  /// In en, this message translates to:
  /// **'Please enter your password'**
  String get pleaseFillPassword;

  /// No description provided for @passwordTooShort.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 6 characters'**
  String get passwordTooShort;

  /// No description provided for @pleaseFillName.
  ///
  /// In en, this message translates to:
  /// **'Please enter your name'**
  String get pleaseFillName;

  /// No description provided for @nameTooShort.
  ///
  /// In en, this message translates to:
  /// **'Name must be at least 2 characters'**
  String get nameTooShort;

  /// No description provided for @pleaseFillConfirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Please confirm your password'**
  String get pleaseFillConfirmPassword;

  /// No description provided for @passwordMismatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get passwordMismatch;

  /// No description provided for @incorrectCredentials.
  ///
  /// In en, this message translates to:
  /// **'Incorrect email or password'**
  String get incorrectCredentials;

  /// No description provided for @emailAlreadyExists.
  ///
  /// In en, this message translates to:
  /// **'This email is already registered'**
  String get emailAlreadyExists;

  /// No description provided for @pleaseAcceptTerms.
  ///
  /// In en, this message translates to:
  /// **'Please accept the terms of service'**
  String get pleaseAcceptTerms;

  /// No description provided for @errorOccurred.
  ///
  /// In en, this message translates to:
  /// **'An error occurred: {error}'**
  String errorOccurred(String error);

  /// No description provided for @loginWithGoogle.
  ///
  /// In en, this message translates to:
  /// **'Google'**
  String get loginWithGoogle;

  /// No description provided for @loginWithFacebook.
  ///
  /// In en, this message translates to:
  /// **'Facebook'**
  String get loginWithFacebook;

  /// No description provided for @orLoginWith.
  ///
  /// In en, this message translates to:
  /// **'Or login with'**
  String get orLoginWith;

  /// No description provided for @orRegisterWith.
  ///
  /// In en, this message translates to:
  /// **'Or register with'**
  String get orRegisterWith;

  /// No description provided for @googleLoginFailed.
  ///
  /// In en, this message translates to:
  /// **'Google login failed: {error}'**
  String googleLoginFailed(String error);

  /// No description provided for @facebookLoginFailed.
  ///
  /// In en, this message translates to:
  /// **'Facebook login failed: {error}'**
  String facebookLoginFailed(String error);

  /// No description provided for @googleRegisterFailed.
  ///
  /// In en, this message translates to:
  /// **'Google registration failed: {error}'**
  String googleRegisterFailed(String error);

  /// No description provided for @facebookRegisterFailed.
  ///
  /// In en, this message translates to:
  /// **'Facebook registration failed: {error}'**
  String facebookRegisterFailed(String error);

  /// No description provided for @learnChineseEasily.
  ///
  /// In en, this message translates to:
  /// **'Learn Chinese Easily'**
  String get learnChineseEasily;

  /// No description provided for @studyChinese.
  ///
  /// In en, this message translates to:
  /// **'学习中文'**
  String get studyChinese;

  /// No description provided for @passwordNotMatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get passwordNotMatch;

  /// No description provided for @logout.
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get logout;

  /// No description provided for @logoutConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to logout?'**
  String get logoutConfirm;

  /// No description provided for @logoutSuccess.
  ///
  /// In en, this message translates to:
  /// **'Logout successful'**
  String get logoutSuccess;

  /// No description provided for @editProfile.
  ///
  /// In en, this message translates to:
  /// **'Edit Profile'**
  String get editProfile;

  /// No description provided for @updatePersonalInfo.
  ///
  /// In en, this message translates to:
  /// **'Update personal information'**
  String get updatePersonalInfo;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @vietnamese.
  ///
  /// In en, this message translates to:
  /// **'Vietnamese'**
  String get vietnamese;

  /// No description provided for @notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// No description provided for @manageNotifications.
  ///
  /// In en, this message translates to:
  /// **'Manage your notifications'**
  String get manageNotifications;

  /// No description provided for @security.
  ///
  /// In en, this message translates to:
  /// **'Security'**
  String get security;

  /// No description provided for @changePasswordAndSecurity.
  ///
  /// In en, this message translates to:
  /// **'Change password, account security'**
  String get changePasswordAndSecurity;

  /// No description provided for @helpAndSupport.
  ///
  /// In en, this message translates to:
  /// **'Help & Support'**
  String get helpAndSupport;

  /// No description provided for @faqAndContact.
  ///
  /// In en, this message translates to:
  /// **'FAQ, contact'**
  String get faqAndContact;

  /// No description provided for @aboutApp.
  ///
  /// In en, this message translates to:
  /// **'About App'**
  String get aboutApp;

  /// No description provided for @version.
  ///
  /// In en, this message translates to:
  /// **'Version 1.0.0'**
  String get version;

  /// No description provided for @memberSince.
  ///
  /// In en, this message translates to:
  /// **'Member since {date}'**
  String memberSince(String date);

  /// Words learned count
  ///
  /// In en, this message translates to:
  /// **'Words Learned'**
  String get wordsLearned;

  /// No description provided for @streakDays.
  ///
  /// In en, this message translates to:
  /// **'Streak Days'**
  String get streakDays;

  /// No description provided for @points.
  ///
  /// In en, this message translates to:
  /// **'Points'**
  String get points;

  /// No description provided for @cannotLoadUser.
  ///
  /// In en, this message translates to:
  /// **'Cannot load user information'**
  String get cannotLoadUser;

  /// No description provided for @cannotOpenLink.
  ///
  /// In en, this message translates to:
  /// **'Cannot open link'**
  String get cannotOpenLink;

  /// No description provided for @myLists.
  ///
  /// In en, this message translates to:
  /// **'My Lists'**
  String get myLists;

  /// No description provided for @dailyWords.
  ///
  /// In en, this message translates to:
  /// **'Daily Words'**
  String get dailyWords;

  /// No description provided for @learningCategories.
  ///
  /// In en, this message translates to:
  /// **'Learning Categories'**
  String get learningCategories;

  /// No description provided for @welcomeToLanGeek.
  ///
  /// In en, this message translates to:
  /// **'Welcome to LanGeek!'**
  String get welcomeToLanGeek;

  /// No description provided for @startYourLearningJourney.
  ///
  /// In en, this message translates to:
  /// **'Start your learning journey'**
  String get startYourLearningJourney;

  /// My vocabulary list title
  ///
  /// In en, this message translates to:
  /// **'My List'**
  String get myList;

  /// Number of saved words
  ///
  /// In en, this message translates to:
  /// **'{count} words'**
  String savedWords(int count);

  /// Daily vocabulary title
  ///
  /// In en, this message translates to:
  /// **'Daily Vocabulary'**
  String get dailyVocabulary;

  /// Number of new words
  ///
  /// In en, this message translates to:
  /// **'{count} new words'**
  String newWords(int count);

  /// Recommended badge text
  ///
  /// In en, this message translates to:
  /// **'Recommended'**
  String get recommended;

  /// Banner title to start learning Chinese
  ///
  /// In en, this message translates to:
  /// **'Start learning Chinese\nright now'**
  String get startLearnChinese;

  /// Start button text
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get start;

  /// Category: Based on HSK level
  ///
  /// In en, this message translates to:
  /// **'Based On Level'**
  String get basedOnLevel;

  /// Category: Level assessment test
  ///
  /// In en, this message translates to:
  /// **'Level Test'**
  String get levelTest;

  /// Category: Most popular vocabulary
  ///
  /// In en, this message translates to:
  /// **'Most Popular'**
  String get mostPopular;

  /// Category: Topic based vocabulary
  ///
  /// In en, this message translates to:
  /// **'Topic Based'**
  String get topicBased;

  /// Category: Textbook vocabulary
  ///
  /// In en, this message translates to:
  /// **'Textbooks'**
  String get textbooks;

  /// Category: Categorized vocabulary list
  ///
  /// In en, this message translates to:
  /// **'Categorized List'**
  String get categorizedList;

  /// Number of lessons in category
  ///
  /// In en, this message translates to:
  /// **'{count} Lessons'**
  String lessons(int count);

  /// Change language title
  ///
  /// In en, this message translates to:
  /// **'Change Language'**
  String get changeLanguage;

  /// Language changed success message
  ///
  /// In en, this message translates to:
  /// **'Language changed successfully'**
  String get languageChanged;

  /// English language name
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get english;

  /// Title for the list of Chinese radicals
  ///
  /// In en, this message translates to:
  /// **'List of Radicals'**
  String get listOfRadicals;

  /// Sort sheet title
  ///
  /// In en, this message translates to:
  /// **'Sort by'**
  String get sortBy;

  /// Filter option: All characters
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get allCharacters;

  /// Filter option: Learned characters
  ///
  /// In en, this message translates to:
  /// **'Learned'**
  String get learned;

  /// Filter option: Not learned characters
  ///
  /// In en, this message translates to:
  /// **'Not Learned'**
  String get notLearned;

  /// Filter option: Favorite characters
  ///
  /// In en, this message translates to:
  /// **'Favorite'**
  String get favorite;

  /// Sort option: Default order
  ///
  /// In en, this message translates to:
  /// **'Default order'**
  String get defaultOrder;

  /// Sort option: By stroke count
  ///
  /// In en, this message translates to:
  /// **'Stroke count'**
  String get strokeCount;

  /// Sort option: Alphabetical order
  ///
  /// In en, this message translates to:
  /// **'Alphabetical'**
  String get alphabetical;

  /// Search bar placeholder for character list
  ///
  /// In en, this message translates to:
  /// **'Search character, pinyin, meaning...'**
  String get searchCharacterPlaceholder;

  /// Level selector subtitle
  ///
  /// In en, this message translates to:
  /// **'Select HSK level'**
  String get selectHskLevel;

  /// HSK level 1 label
  ///
  /// In en, this message translates to:
  /// **'HSK 1'**
  String get hskLevel1;

  /// HSK level 2 label
  ///
  /// In en, this message translates to:
  /// **'HSK 2'**
  String get hskLevel2;

  /// HSK level 3 label
  ///
  /// In en, this message translates to:
  /// **'HSK 3'**
  String get hskLevel3;

  /// HSK level 4 label
  ///
  /// In en, this message translates to:
  /// **'HSK 4'**
  String get hskLevel4;

  /// HSK level 5 label
  ///
  /// In en, this message translates to:
  /// **'HSK 5'**
  String get hskLevel5;

  /// HSK level 6 label
  ///
  /// In en, this message translates to:
  /// **'HSK 6'**
  String get hskLevel6;

  /// HSK 1 level description
  ///
  /// In en, this message translates to:
  /// **'Basic - 150 words'**
  String get levelDescription1;

  /// HSK 2 level description
  ///
  /// In en, this message translates to:
  /// **'Elementary - 300 words'**
  String get levelDescription2;

  /// HSK 3 level description
  ///
  /// In en, this message translates to:
  /// **'Lower Intermediate - 600 words'**
  String get levelDescription3;

  /// HSK 4 level description
  ///
  /// In en, this message translates to:
  /// **'Intermediate - 1200 words'**
  String get levelDescription4;

  /// HSK 5 level description
  ///
  /// In en, this message translates to:
  /// **'Upper Intermediate - 2500 words'**
  String get levelDescription5;

  /// HSK 6 level description
  ///
  /// In en, this message translates to:
  /// **'Advanced - 5000+ words'**
  String get levelDescription6;

  /// Empty state message when no characters match search
  ///
  /// In en, this message translates to:
  /// **'No characters found'**
  String get noCharactersFound;

  /// Error message when failing to load characters
  ///
  /// In en, this message translates to:
  /// **'Error loading characters'**
  String get errorLoadingCharacters;

  /// Number of strokes in character
  ///
  /// In en, this message translates to:
  /// **'{count} strokes'**
  String strokesCount(int count);

  /// No description provided for @changeLanguagePrompt.
  ///
  /// In en, this message translates to:
  /// **'Change language to {language}?'**
  String changeLanguagePrompt(String language);

  /// Application name
  ///
  /// In en, this message translates to:
  /// **'NihaoBuddy'**
  String get appName;

  /// Greeting message for user
  ///
  /// In en, this message translates to:
  /// **'Hi, {userName}! Let\'s learn!'**
  String greetingUser(String userName);

  /// Daily lesson card title
  ///
  /// In en, this message translates to:
  /// **'Daily Lesson'**
  String get dailyLesson;

  /// Unlock lesson text
  ///
  /// In en, this message translates to:
  /// **'Unlock \"{lessonName}\"'**
  String unlockLesson(String lessonName);

  /// First unit name
  ///
  /// In en, this message translates to:
  /// **'Unit 1: Greetings!'**
  String get unit1Greeting;

  /// Start lesson button
  ///
  /// In en, this message translates to:
  /// **'Start Lesson'**
  String get startLesson;

  /// Practice zone section title
  ///
  /// In en, this message translates to:
  /// **'Practice Zone'**
  String get practiceZone;

  /// Characters practice option
  ///
  /// In en, this message translates to:
  /// **'Characters'**
  String get characters;

  /// Quiz practice option
  ///
  /// In en, this message translates to:
  /// **'Quiz'**
  String get quiz;

  /// Exam practice option
  ///
  /// In en, this message translates to:
  /// **'Exam'**
  String get exam;

  /// View all button
  ///
  /// In en, this message translates to:
  /// **'View all'**
  String get viewAll;

  /// Mock exam title
  ///
  /// In en, this message translates to:
  /// **'Mock Exam'**
  String get mockExam;

  /// Subtitle for mock exam
  ///
  /// In en, this message translates to:
  /// **'Practice exam environment'**
  String get practiceExamEnvironment;

  /// Real mock exam title
  ///
  /// In en, this message translates to:
  /// **'Real Mock Exam'**
  String get realMockExam;

  /// Subtitle for real mock exam
  ///
  /// In en, this message translates to:
  /// **'Simulated real exam environment'**
  String get simulatedRealExamEnvironment;

  /// Title for new Chinese exams
  ///
  /// In en, this message translates to:
  /// **'New Chinese Exams'**
  String get newChineseExams;

  /// Subtitle for new Chinese exams
  ///
  /// In en, this message translates to:
  /// **'Latest exam format with comprehensive questions'**
  String get latestExamFormat;

  /// Progress overview section title
  ///
  /// In en, this message translates to:
  /// **'Progress Overview'**
  String get progressOverview;

  /// Skills fluency percentage
  ///
  /// In en, this message translates to:
  /// **'Skills: {percent}% Fluent'**
  String skillsFluent(int percent);

  /// Streak days count
  ///
  /// In en, this message translates to:
  /// **'Streak: {days} Days'**
  String streakDaysCount(int days);

  /// Friends activity section title
  ///
  /// In en, this message translates to:
  /// **'Friends\' Activity'**
  String get friendsActivity;

  /// Friend completed lesson message
  ///
  /// In en, this message translates to:
  /// **'{friendName} completed \'{lessonName}\'!'**
  String friendCompletedLesson(String friendName, String lessonName);

  /// Grammar category
  ///
  /// In en, this message translates to:
  /// **'Grammar'**
  String get grammar;

  /// Grammar subtitle in Vietnamese
  ///
  /// In en, this message translates to:
  /// **'Ngữ Pháp'**
  String get grammarSubtitle;

  /// Vocabulary subtitle in Vietnamese
  ///
  /// In en, this message translates to:
  /// **'Từ Vựng'**
  String get vocabularySubtitle;

  /// Pronunciation subtitle in Vietnamese
  ///
  /// In en, this message translates to:
  /// **'Phát âm'**
  String get pronunciationSubtitle;

  /// Expressions category
  ///
  /// In en, this message translates to:
  /// **'Expressions'**
  String get expressions;

  /// Expressions subtitle in Vietnamese
  ///
  /// In en, this message translates to:
  /// **'Cụm từ'**
  String get expressionsSubtitle;

  /// Reading subtitle in Vietnamese
  ///
  /// In en, this message translates to:
  /// **'Đọc'**
  String get readingSubtitle;

  /// Start quiz button
  ///
  /// In en, this message translates to:
  /// **'Start Quiz'**
  String get startQuiz;

  /// Questions label
  ///
  /// In en, this message translates to:
  /// **'Questions'**
  String get questions;

  /// Minutes label
  ///
  /// In en, this message translates to:
  /// **'{count} mins'**
  String minutes(int count);

  /// Question label
  ///
  /// In en, this message translates to:
  /// **'Question'**
  String get question;

  /// Of preposition
  ///
  /// In en, this message translates to:
  /// **'of'**
  String get ofPreposition;

  /// Skip button
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skip;

  /// Continue button
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueText;

  /// Exit button
  ///
  /// In en, this message translates to:
  /// **'Exit'**
  String get exit;

  /// Cancel button
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// Exit confirmation message
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to exit the quiz? Your progress will be lost.'**
  String get exitConfirmation;

  /// Your score label
  ///
  /// In en, this message translates to:
  /// **'Your Score'**
  String get yourScore;

  /// Correct answers label
  ///
  /// In en, this message translates to:
  /// **'Correct'**
  String get correct;

  /// Incorrect answers label
  ///
  /// In en, this message translates to:
  /// **'Incorrect'**
  String get incorrect;

  /// Skipped questions label
  ///
  /// In en, this message translates to:
  /// **'Skipped'**
  String get skipped;

  /// Total questions label
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get total;

  /// Back to home button
  ///
  /// In en, this message translates to:
  /// **'Back to Home'**
  String get backToHome;

  /// Review answers button
  ///
  /// In en, this message translates to:
  /// **'Review Answers'**
  String get reviewAnswers;

  /// Quiz hub page title
  ///
  /// In en, this message translates to:
  /// **'Quiz Hub'**
  String get quizHub;

  /// Challenge header
  ///
  /// In en, this message translates to:
  /// **'Challenge Yourself!'**
  String get challengeYourself;

  /// Test knowledge subtitle
  ///
  /// In en, this message translates to:
  /// **'Test your knowledge with various quiz types'**
  String get testYourKnowledge;

  /// Progress section title
  ///
  /// In en, this message translates to:
  /// **'Your Progress'**
  String get yourProgress;

  /// Radical quiz title
  ///
  /// In en, this message translates to:
  /// **'Radical Quiz'**
  String get radicalQuiz;

  /// Radical quiz description
  ///
  /// In en, this message translates to:
  /// **'Test Chinese radicals'**
  String get radicalQuizDesc;

  /// HSK exams title
  ///
  /// In en, this message translates to:
  /// **'HSK Exams'**
  String get hskExams;

  /// HSK exams description
  ///
  /// In en, this message translates to:
  /// **'Practice HSK by level'**
  String get hskExamsDesc;

  /// Reading tests title
  ///
  /// In en, this message translates to:
  /// **'Reading Tests'**
  String get readingTests;

  /// Reading tests description
  ///
  /// In en, this message translates to:
  /// **'Practice Chinese reading comprehension'**
  String get readingTestsDesc;

  /// Listening tests title
  ///
  /// In en, this message translates to:
  /// **'Listening Tests'**
  String get listeningTests;

  /// Listening tests description
  ///
  /// In en, this message translates to:
  /// **'Practice Chinese listening'**
  String get listeningTestsDesc;

  /// Mock exams study method
  ///
  /// In en, this message translates to:
  /// **'Mock Exams'**
  String get mockExams;

  /// Mock exams description
  ///
  /// In en, this message translates to:
  /// **'HSK practice tests'**
  String get mockExamsDesc;

  /// Real mock exams title
  ///
  /// In en, this message translates to:
  /// **'Real Mock Exams'**
  String get realMockExams;

  /// Real mock exams description
  ///
  /// In en, this message translates to:
  /// **'Actual HSK tests'**
  String get realMockExamsDesc;

  /// Exams label
  ///
  /// In en, this message translates to:
  /// **'exams'**
  String get exams;

  /// Vocabulary quiz title
  ///
  /// In en, this message translates to:
  /// **'Vocabulary Quiz'**
  String get vocabularyQuiz;

  /// Vocabulary quiz description
  ///
  /// In en, this message translates to:
  /// **'Test your vocabulary'**
  String get vocabularyQuizDesc;

  /// Grammar quiz title
  ///
  /// In en, this message translates to:
  /// **'Grammar Quiz'**
  String get grammarQuiz;

  /// Grammar quiz description
  ///
  /// In en, this message translates to:
  /// **'Test grammar rules'**
  String get grammarQuizDesc;

  /// Listening quiz title
  ///
  /// In en, this message translates to:
  /// **'Listening Quiz'**
  String get listeningQuiz;

  /// Listening quiz description
  ///
  /// In en, this message translates to:
  /// **'Test listening skills'**
  String get listeningQuizDesc;

  /// Coming soon label
  ///
  /// In en, this message translates to:
  /// **'Coming Soon'**
  String get comingSoon;

  /// Coming soon message
  ///
  /// In en, this message translates to:
  /// **'This feature is coming soon'**
  String get comingSoonMessage;

  /// OK button
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get ok;

  /// Completed label
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get completed;

  /// Best score label
  ///
  /// In en, this message translates to:
  /// **'Best Score'**
  String get bestScore;

  /// Total time label
  ///
  /// In en, this message translates to:
  /// **'Total Time'**
  String get totalTime;

  /// Vocabulary learning page title
  ///
  /// In en, this message translates to:
  /// **'Vocabulary Learning'**
  String get vocabularyLearning;

  /// Search results indicator
  ///
  /// In en, this message translates to:
  /// **'search results'**
  String get searchResults;

  /// No vocabulary found message
  ///
  /// In en, this message translates to:
  /// **'No vocabulary found'**
  String get noVocabularyFound;

  /// Try different search suggestion
  ///
  /// In en, this message translates to:
  /// **'Try a different search term or level'**
  String get tryDifferentSearch;

  /// Tap to change level hint
  ///
  /// In en, this message translates to:
  /// **'Tap to change level'**
  String get tapToChangeLevel;

  /// Level label
  ///
  /// In en, this message translates to:
  /// **'Level'**
  String get level;

  /// Topics label
  ///
  /// In en, this message translates to:
  /// **'Topics'**
  String get topics;

  /// Search topics placeholder
  ///
  /// In en, this message translates to:
  /// **'Search topics...'**
  String get searchTopics;

  /// No topics found message
  ///
  /// In en, this message translates to:
  /// **'No topics found'**
  String get noTopicsFound;

  /// Clear search button
  ///
  /// In en, this message translates to:
  /// **'Clear search'**
  String get clearSearch;

  /// Vocabulary level page title
  ///
  /// In en, this message translates to:
  /// **'Based On Level'**
  String get vocabularyLevelPageTitle;

  /// No levels found message
  ///
  /// In en, this message translates to:
  /// **'No levels found'**
  String get noLevelsFound;

  /// HSK 1 description
  ///
  /// In en, this message translates to:
  /// **'Basic - 150 essential words'**
  String get hsk1Description;

  /// HSK 2 description
  ///
  /// In en, this message translates to:
  /// **'Elementary - 300 everyday communication words'**
  String get hsk2Description;

  /// HSK 3 description
  ///
  /// In en, this message translates to:
  /// **'Lower Intermediate - 600 common words'**
  String get hsk3Description;

  /// HSK 4 description
  ///
  /// In en, this message translates to:
  /// **'Intermediate - 1200 advanced words'**
  String get hsk4Description;

  /// HSK 5 description
  ///
  /// In en, this message translates to:
  /// **'Upper Intermediate - 2500 specialized words'**
  String get hsk5Description;

  /// HSK 6 description
  ///
  /// In en, this message translates to:
  /// **'Advanced - 5000+ complex words'**
  String get hsk6Description;

  /// Topic vocabulary subtitle
  ///
  /// In en, this message translates to:
  /// **'Topic {topicId} Vocabulary'**
  String topicVocabulary(int topicId);

  /// HSK level vocabulary subtitle
  ///
  /// In en, this message translates to:
  /// **'HSK {level} Vocabulary'**
  String hskVocabulary(String level);

  /// Review mode button
  ///
  /// In en, this message translates to:
  /// **'Review'**
  String get review;

  /// Flashcard mode button
  ///
  /// In en, this message translates to:
  /// **'Flashcard'**
  String get flashcard;

  /// Spelling mode button
  ///
  /// In en, this message translates to:
  /// **'Spelling'**
  String get spelling;

  /// Question mode button
  ///
  /// In en, this message translates to:
  /// **'Question'**
  String get questionMode;

  /// Part of speech label
  ///
  /// In en, this message translates to:
  /// **'Part of Speech'**
  String get partOfSpeech;

  /// Traditional Chinese label
  ///
  /// In en, this message translates to:
  /// **'Traditional'**
  String get traditional;

  /// Stroke count label
  ///
  /// In en, this message translates to:
  /// **'Strokes'**
  String get strokeCountLabel;

  /// Example sentence label
  ///
  /// In en, this message translates to:
  /// **'Example'**
  String get example;

  /// No vocabulary message
  ///
  /// In en, this message translates to:
  /// **'No vocabulary for topic {topicName}'**
  String noVocabularyForTopic(String topicName);

  /// Definition label
  ///
  /// In en, this message translates to:
  /// **'Definition'**
  String get definition;

  /// Flashcard mode selection dialog title
  ///
  /// In en, this message translates to:
  /// **'Choose Flashcard Mode'**
  String get chooseFlashcardMode;

  /// Word-first flashcard mode title
  ///
  /// In en, this message translates to:
  /// **'Word-First Mode'**
  String get wordFirstMode;

  /// Word-first mode description
  ///
  /// In en, this message translates to:
  /// **'Display English word first'**
  String get displayEnglishFirst;

  /// Meaning-first flashcard mode title
  ///
  /// In en, this message translates to:
  /// **'Meaning-First Mode'**
  String get meaningFirstMode;

  /// Meaning-first mode description
  ///
  /// In en, this message translates to:
  /// **'Display Vietnamese meaning first'**
  String get displayVietnameseFirst;

  /// Exit lesson confirmation dialog title
  ///
  /// In en, this message translates to:
  /// **'Exit Lesson?'**
  String get exitLesson;

  /// Exit lesson confirmation message
  ///
  /// In en, this message translates to:
  /// **'Your learning progress will not be saved. Are you sure you want to exit?'**
  String get exitLessonMessage;

  /// Accuracy label in completion screen
  ///
  /// In en, this message translates to:
  /// **'Accuracy'**
  String get accuracy;

  /// Wrong answers label
  ///
  /// In en, this message translates to:
  /// **'Wrong'**
  String get wrong;

  /// Learn again button text
  ///
  /// In en, this message translates to:
  /// **'Learn Again'**
  String get learnAgain;

  /// Button text to flip flashcard and view definition
  ///
  /// In en, this message translates to:
  /// **'Tap to view definition'**
  String get tapToViewDefinition;

  /// AI Tutor page title
  ///
  /// In en, this message translates to:
  /// **'AI Tutor'**
  String get aiTutor;

  /// Chat history page title
  ///
  /// In en, this message translates to:
  /// **'Chat History'**
  String get chatHistory;

  /// Clear conversation button
  ///
  /// In en, this message translates to:
  /// **'Clear Conversation'**
  String get clearConversation;

  /// Clear conversation confirmation message
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to clear this conversation?'**
  String get clearConversationConfirm;

  /// Clear button
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get clear;

  /// Message input placeholder
  ///
  /// In en, this message translates to:
  /// **'Type your message...'**
  String get typeMessage;

  /// Welcome message for AI tutor
  ///
  /// In en, this message translates to:
  /// **'Welcome to AI Tutor'**
  String get welcomeToAiTutor;

  /// AI tutor welcome description
  ///
  /// In en, this message translates to:
  /// **'Ask me anything about Chinese language!\nI can help you with vocabulary, grammar, and more.'**
  String get aiTutorDescription;

  /// Empty history message
  ///
  /// In en, this message translates to:
  /// **'No chat history yet'**
  String get noHistory;

  /// Start chatting suggestion
  ///
  /// In en, this message translates to:
  /// **'Start chatting with the AI tutor to see your history here'**
  String get startChatting;

  /// Delete chat dialog title
  ///
  /// In en, this message translates to:
  /// **'Delete Chat'**
  String get deleteChat;

  /// Delete chat confirmation message
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this chat?'**
  String get deleteChatConfirm;

  /// Delete button
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// Clear all history dialog title
  ///
  /// In en, this message translates to:
  /// **'Clear All History'**
  String get clearAllHistory;

  /// Clear all history confirmation message
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to clear all chat history? This action cannot be undone.'**
  String get clearAllHistoryConfirm;

  /// Clear all button
  ///
  /// In en, this message translates to:
  /// **'Clear All'**
  String get clearAll;

  /// Loading text
  ///
  /// In en, this message translates to:
  /// **'Loading...'**
  String get loading;

  /// Multiple choice quiz type
  ///
  /// In en, this message translates to:
  /// **'Multiple Choice'**
  String get multipleChoice;

  /// Options label
  ///
  /// In en, this message translates to:
  /// **'options'**
  String get options;

  /// Instruction to select correct meaning
  ///
  /// In en, this message translates to:
  /// **'Select the correct meaning'**
  String get selectCorrectMeaning;

  /// Confirm button
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// See results button
  ///
  /// In en, this message translates to:
  /// **'See Results'**
  String get seeResults;

  /// Next question button
  ///
  /// In en, this message translates to:
  /// **'Next Question'**
  String get nextQuestion;

  /// Exit quiz confirmation message
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to exit? Your progress will be lost.'**
  String get exitQuizConfirmation;

  /// Time label
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get time;

  /// Done button
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// Learned words label
  ///
  /// In en, this message translates to:
  /// **'Learned Words'**
  String get learnedWords;

  /// Not learned yet label
  ///
  /// In en, this message translates to:
  /// **'Not Learned Yet'**
  String get notLearnedYet;

  /// Progress saved notification
  ///
  /// In en, this message translates to:
  /// **'Progress Saved'**
  String get progressSaved;

  /// Monday short form
  ///
  /// In en, this message translates to:
  /// **'Mon'**
  String get mondayShort;

  /// Tuesday short form
  ///
  /// In en, this message translates to:
  /// **'Tue'**
  String get tuesdayShort;

  /// Wednesday short form
  ///
  /// In en, this message translates to:
  /// **'Wed'**
  String get wednesdayShort;

  /// Thursday short form
  ///
  /// In en, this message translates to:
  /// **'Thu'**
  String get thursdayShort;

  /// Friday short form
  ///
  /// In en, this message translates to:
  /// **'Fri'**
  String get fridayShort;

  /// Saturday short form
  ///
  /// In en, this message translates to:
  /// **'Sat'**
  String get saturdayShort;

  /// Sunday short form
  ///
  /// In en, this message translates to:
  /// **'Sun'**
  String get sundayShort;

  /// Streak card title
  ///
  /// In en, this message translates to:
  /// **'One step a day'**
  String get oneStepADay;

  /// Online time in minutes
  ///
  /// In en, this message translates to:
  /// **'Online {minutes} minutes'**
  String onlineMinutes(int minutes);

  /// No description provided for @examDetails.
  ///
  /// In en, this message translates to:
  /// **'Exam Details'**
  String get examDetails;

  /// No description provided for @examInformation.
  ///
  /// In en, this message translates to:
  /// **'Exam Information'**
  String get examInformation;

  /// No description provided for @completeExamDetails.
  ///
  /// In en, this message translates to:
  /// **'Complete all sections to finish the exam'**
  String get completeExamDetails;

  /// No description provided for @totalQuestionsLabel.
  ///
  /// In en, this message translates to:
  /// **'Total Questions'**
  String get totalQuestionsLabel;

  /// No description provided for @durationLabel.
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get durationLabel;

  /// No description provided for @minutesValue.
  ///
  /// In en, this message translates to:
  /// **'{count} minutes'**
  String minutesValue(Object count);

  /// No description provided for @examSections.
  ///
  /// In en, this message translates to:
  /// **'Exam Sections'**
  String get examSections;

  /// No description provided for @questionsAndMinutes.
  ///
  /// In en, this message translates to:
  /// **'{questions} questions • {minutes} min'**
  String questionsAndMinutes(Object minutes, Object questions);

  /// No description provided for @startExam.
  ///
  /// In en, this message translates to:
  /// **'Start Exam'**
  String get startExam;

  /// No description provided for @listeningSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Listening Section'**
  String get listeningSectionTitle;

  /// No description provided for @listeningSectionInstructions.
  ///
  /// In en, this message translates to:
  /// **'Listen carefully and answer the questions'**
  String get listeningSectionInstructions;

  /// No description provided for @readingSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Reading Section'**
  String get readingSectionTitle;

  /// No description provided for @readingSectionInstructions.
  ///
  /// In en, this message translates to:
  /// **'Read carefully and answer the questions'**
  String get readingSectionInstructions;

  /// No description provided for @exitExam.
  ///
  /// In en, this message translates to:
  /// **'Exit Exam'**
  String get exitExam;

  /// No description provided for @exitExamMessage.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to exit? Your progress will be lost.'**
  String get exitExamMessage;

  /// No description provided for @timesUp.
  ///
  /// In en, this message translates to:
  /// **'Time\'s Up!'**
  String get timesUp;

  /// No description provided for @submitExam.
  ///
  /// In en, this message translates to:
  /// **'Submit Exam'**
  String get submitExam;

  /// No description provided for @timeExpiredMessage.
  ///
  /// In en, this message translates to:
  /// **'Time has expired. Your exam will be submitted automatically.'**
  String get timeExpiredMessage;

  /// No description provided for @answeredQuestionsCount.
  ///
  /// In en, this message translates to:
  /// **'You have answered {count} out of {total} questions'**
  String answeredQuestionsCount(Object count, Object total);

  /// No description provided for @unansweredQuestionsWarning.
  ///
  /// In en, this message translates to:
  /// **'You have {count} unanswered questions. Do you want to continue?'**
  String unansweredQuestionsWarning(Object count);

  /// No description provided for @confirmSubmitExam.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to submit?'**
  String get confirmSubmitExam;

  /// No description provided for @continueExamButton.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueExamButton;

  /// No description provided for @viewResults.
  ///
  /// In en, this message translates to:
  /// **'View Results'**
  String get viewResults;

  /// No description provided for @submit.
  ///
  /// In en, this message translates to:
  /// **'Submit'**
  String get submit;

  /// No description provided for @errorLoadingExam.
  ///
  /// In en, this message translates to:
  /// **'Error loading exam'**
  String get errorLoadingExam;

  /// No description provided for @goBack.
  ///
  /// In en, this message translates to:
  /// **'Go Back'**
  String get goBack;

  /// No description provided for @congratulations.
  ///
  /// In en, this message translates to:
  /// **'Congratulations!'**
  String get congratulations;

  /// No description provided for @goodEffort.
  ///
  /// In en, this message translates to:
  /// **'Good Effort!'**
  String get goodEffort;

  /// No description provided for @youPassedExam.
  ///
  /// In en, this message translates to:
  /// **'You passed the exam!'**
  String get youPassedExam;

  /// No description provided for @keepPracticing.
  ///
  /// In en, this message translates to:
  /// **'Keep practicing to improve'**
  String get keepPracticing;

  /// No description provided for @score.
  ///
  /// In en, this message translates to:
  /// **'Score'**
  String get score;

  /// No description provided for @totalTimeLabel.
  ///
  /// In en, this message translates to:
  /// **'Total Time'**
  String get totalTimeLabel;

  /// No description provided for @swipeToContinue.
  ///
  /// In en, this message translates to:
  /// **'Swipe to continue'**
  String get swipeToContinue;

  /// No description provided for @totalQuestions.
  ///
  /// In en, this message translates to:
  /// **'{count} Questions'**
  String totalQuestions(Object count);

  /// No description provided for @duration.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min'**
  String duration(Object minutes);

  /// No description provided for @sectionsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} Sections'**
  String sectionsCount(Object count);

  /// No description provided for @hskExam.
  ///
  /// In en, this message translates to:
  /// **'HSK Exam'**
  String get hskExam;

  /// No description provided for @examSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Select an exam to start'**
  String get examSubtitle;

  /// No description provided for @hskExamDescription.
  ///
  /// In en, this message translates to:
  /// **'Official HSK format exams'**
  String get hskExamDescription;

  /// No description provided for @errorLoadingExams.
  ///
  /// In en, this message translates to:
  /// **'Error loading exams'**
  String get errorLoadingExams;

  /// No description provided for @hsk1RealMockExam.
  ///
  /// In en, this message translates to:
  /// **'HSK 1 Real Mock Exam'**
  String get hsk1RealMockExam;

  /// No description provided for @hsk1MockExams.
  ///
  /// In en, this message translates to:
  /// **'HSK 1 Mock Exams'**
  String get hsk1MockExams;

  /// No description provided for @noExamsAvailable.
  ///
  /// In en, this message translates to:
  /// **'No exams available'**
  String get noExamsAvailable;

  /// No description provided for @downloadingExamContent.
  ///
  /// In en, this message translates to:
  /// **'Downloading exam content...'**
  String get downloadingExamContent;

  /// No description provided for @error.
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get error;

  /// No description provided for @progressLabel.
  ///
  /// In en, this message translates to:
  /// **'Progress'**
  String get progressLabel;

  /// No description provided for @levelLabel.
  ///
  /// In en, this message translates to:
  /// **'Level'**
  String get levelLabel;

  /// No description provided for @downloadAndStart.
  ///
  /// In en, this message translates to:
  /// **'Download and Start'**
  String get downloadAndStart;

  /// No description provided for @continueExam.
  ///
  /// In en, this message translates to:
  /// **'Continue Exam'**
  String get continueExam;

  /// No description provided for @youAreAboutToStart.
  ///
  /// In en, this message translates to:
  /// **'You are about to start'**
  String get youAreAboutToStart;

  /// Profile page title
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// Account section title
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get account;

  /// Achievements section title
  ///
  /// In en, this message translates to:
  /// **'Achievements'**
  String get achievements;

  /// Statistical section title
  ///
  /// In en, this message translates to:
  /// **'Statistical'**
  String get statistical;

  /// Learning progress section title
  ///
  /// In en, this message translates to:
  /// **'Learning Progress'**
  String get learningProgress;

  /// Average exam score label
  ///
  /// In en, this message translates to:
  /// **'Average Exam Score'**
  String get averageExamScore;

  /// Memorize section title
  ///
  /// In en, this message translates to:
  /// **'Memorize'**
  String get memorize;

  /// Support us section title
  ///
  /// In en, this message translates to:
  /// **'Support us'**
  String get supportUs;

  /// Other section title
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get other;

  /// Share app action
  ///
  /// In en, this message translates to:
  /// **'Share the app with friends'**
  String get shareApp;

  /// Suggestions action
  ///
  /// In en, this message translates to:
  /// **'Suggestions for better application'**
  String get suggestions;

  /// Rate app action
  ///
  /// In en, this message translates to:
  /// **'Rate our app 5 stars'**
  String get rateApp;

  /// Web version link
  ///
  /// In en, this message translates to:
  /// **'Hanzii version web'**
  String get webVersion;

  /// Devices manager link
  ///
  /// In en, this message translates to:
  /// **'Devices manager'**
  String get devicesManager;

  /// Sign out action
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get signOut;

  /// Sign out confirmation message
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to sign out?'**
  String get signOutConfirmation;

  /// No achievements message
  ///
  /// In en, this message translates to:
  /// **'No achievements yet'**
  String get noAchievements;

  /// Success message when review is completed
  ///
  /// In en, this message translates to:
  /// **'You have successfully completed the review!'**
  String get completedReview;

  /// Review mode label
  ///
  /// In en, this message translates to:
  /// **'Review'**
  String get reviewMode;

  /// Flashcard practice mode label
  ///
  /// In en, this message translates to:
  /// **'Flashcard Practice'**
  String get flashcardPractice;

  /// Spelling practice mode label
  ///
  /// In en, this message translates to:
  /// **'Spelling Practice'**
  String get spellingPractice;

  /// Quiz mode label
  ///
  /// In en, this message translates to:
  /// **'Quiz'**
  String get quizMode;

  /// Notification when review mode is completed
  ///
  /// In en, this message translates to:
  /// **'Completed Review!'**
  String get completedReviewMode;

  /// Premium upgrade label
  ///
  /// In en, this message translates to:
  /// **'Premium'**
  String get premiumUpgrade;

  /// Premium upgrade message
  ///
  /// In en, this message translates to:
  /// **'To review lessons, upgrade your subscription...'**
  String get premiumMessage;

  /// Instruction for fill in blank questions
  ///
  /// In en, this message translates to:
  /// **'Fill in the blank with the correct word.'**
  String get fillInBlankInstruction;

  /// Next button text
  ///
  /// In en, this message translates to:
  /// **'Next →'**
  String get next;

  /// Spelling exercise title
  ///
  /// In en, this message translates to:
  /// **'Spelling'**
  String get spellingTitle;

  /// Placeholder for word input
  ///
  /// In en, this message translates to:
  /// **'Enter word...'**
  String get enterWord;

  /// Show hint button text
  ///
  /// In en, this message translates to:
  /// **'Show hint'**
  String get showHint;

  /// Hide hint button text
  ///
  /// In en, this message translates to:
  /// **'Hide hint'**
  String get hideHint;

  /// Hint button text
  ///
  /// In en, this message translates to:
  /// **'Hint'**
  String get hint;

  /// Check answer button text
  ///
  /// In en, this message translates to:
  /// **'Check'**
  String get check;

  /// Checking answer status
  ///
  /// In en, this message translates to:
  /// **'Checking...'**
  String get checking;

  /// View result button text
  ///
  /// In en, this message translates to:
  /// **'View result'**
  String get viewResult;

  /// Review result page title
  ///
  /// In en, this message translates to:
  /// **'Review result'**
  String get reviewResult;

  /// Label for correct answer
  ///
  /// In en, this message translates to:
  /// **'Correct'**
  String get correctLabel;

  /// Label for wrong answer
  ///
  /// In en, this message translates to:
  /// **'Wrong'**
  String get wrongLabel;

  /// Label for user's answer
  ///
  /// In en, this message translates to:
  /// **'Your answer: '**
  String get yourAnswer;

  /// Label for correct answer
  ///
  /// In en, this message translates to:
  /// **'Correct answer: '**
  String get correctAnswer;

  /// Label for spelling input
  ///
  /// In en, this message translates to:
  /// **'You entered: '**
  String get youEntered;

  /// Empty input indicator
  ///
  /// In en, this message translates to:
  /// **'(empty)'**
  String get empty;

  /// Fill in blank question type
  ///
  /// In en, this message translates to:
  /// **'Fill in the blank'**
  String get fillInBlankType;

  /// Intermediate level label
  ///
  /// In en, this message translates to:
  /// **'Intermediate'**
  String get intermediate;

  /// Quiz result page title
  ///
  /// In en, this message translates to:
  /// **'Quiz result'**
  String get quizResult;

  /// Label for selected answer in quiz
  ///
  /// In en, this message translates to:
  /// **'You selected: '**
  String get youSelected;

  /// Study methods page title
  ///
  /// In en, this message translates to:
  /// **'Study Methods'**
  String get studyMethods;

  /// Listening exam type
  ///
  /// In en, this message translates to:
  /// **'Listening'**
  String get listeningExam;

  /// Reading exam type
  ///
  /// In en, this message translates to:
  /// **'Reading'**
  String get readingExam;

  /// Vocabulary training exam type
  ///
  /// In en, this message translates to:
  /// **'Vocab training'**
  String get vocabTraining;

  /// Real mock exam type
  ///
  /// In en, this message translates to:
  /// **'Real Mock exam'**
  String get realMockExamType;

  /// Mock exams type
  ///
  /// In en, this message translates to:
  /// **'Mock Exams'**
  String get mockExamsType;

  /// Incorrect answers review type
  ///
  /// In en, this message translates to:
  /// **'Incorrect answers'**
  String get incorrectAnswers;

  /// Online lessons type
  ///
  /// In en, this message translates to:
  /// **'Online Lessons'**
  String get onlineLessons;

  /// Coming soon feature message
  ///
  /// In en, this message translates to:
  /// **'{feature} feature is under development and will be available soon!'**
  String comingSoonFeature(String feature);

  /// Number of exam sets
  ///
  /// In en, this message translates to:
  /// **'{count} Sets'**
  String setsCount(int count);

  /// Available vocabulary lists label
  ///
  /// In en, this message translates to:
  /// **'Available Lists'**
  String get availableLists;

  /// Search vocabulary input placeholder
  ///
  /// In en, this message translates to:
  /// **'Search vocabulary...'**
  String get searchVocabularyPlaceholder;

  /// Vocabulary page subtitle
  ///
  /// In en, this message translates to:
  /// **'Master your HSK & TOCFL words'**
  String get masterYourWords;

  /// Filter by label
  ///
  /// In en, this message translates to:
  /// **'Filter by'**
  String get filterBy;

  /// All levels filter option
  ///
  /// In en, this message translates to:
  /// **'All Levels'**
  String get allLevels;

  /// HSK levels only filter option
  ///
  /// In en, this message translates to:
  /// **'HSK Levels Only'**
  String get hskLevelsOnly;

  /// TOCFL levels only filter option
  ///
  /// In en, this message translates to:
  /// **'TOCFL Levels Only'**
  String get tocflLevelsOnly;

  /// Exit quiz dialog title
  ///
  /// In en, this message translates to:
  /// **'Exit Quiz?'**
  String get exitQuiz;

  /// Progress will be lost warning
  ///
  /// In en, this message translates to:
  /// **'Your progress will be lost.'**
  String get progressWillBeLost;

  /// General search placeholder
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get searchPlaceholder;

  /// Recent searches section title
  ///
  /// In en, this message translates to:
  /// **'Recent searches'**
  String get recentSearches;

  /// Clear button text
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get clearButton;

  /// No search results message
  ///
  /// In en, this message translates to:
  /// **'No results found'**
  String get noResultsFound;

  /// Try different keywords suggestion
  ///
  /// In en, this message translates to:
  /// **'Try different keywords'**
  String get tryDifferentKeywords;

  /// Search across vocabulary placeholder
  ///
  /// In en, this message translates to:
  /// **'Search across all vocabulary'**
  String get searchAcrossVocabulary;

  /// HSK, TOCFL description
  ///
  /// In en, this message translates to:
  /// **'HSK, TOCFL, and more'**
  String get hskTocflAndMore;

  /// New badge label
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get newBadge;

  /// Choose what you hear quiz instruction
  ///
  /// In en, this message translates to:
  /// **'Choose what you hear'**
  String get chooseWhatYouHear;

  /// Which word means quiz instruction
  ///
  /// In en, this message translates to:
  /// **'Which word means:'**
  String get whichWordMeans;

  /// Continue quiz button
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueQuiz;

  /// Try again button
  ///
  /// In en, this message translates to:
  /// **'Try Again'**
  String get tryAgainButton;

  /// Select HSK level modal title
  ///
  /// In en, this message translates to:
  /// **'Select HSK Level'**
  String get selectHSKLevel;

  /// Select TOCFL level modal title
  ///
  /// In en, this message translates to:
  /// **'Select TOCFL Level'**
  String get selectTOCFLLevel;

  /// All TOCFL levels option
  ///
  /// In en, this message translates to:
  /// **'All TOCFL Levels'**
  String get allTOCFLLevels;

  /// Words count label
  ///
  /// In en, this message translates to:
  /// **'words'**
  String get words;

  /// Auto play button
  ///
  /// In en, this message translates to:
  /// **'Auto Play'**
  String get autoPlay;

  /// Stop button
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get stop;

  /// Review quiz button
  ///
  /// In en, this message translates to:
  /// **'Review Quiz'**
  String get reviewQuiz;

  /// Unit review quiz title
  ///
  /// In en, this message translates to:
  /// **'Unit Review Quiz'**
  String get unitReviewQuiz;

  /// Quiz completed title
  ///
  /// In en, this message translates to:
  /// **'Quiz Completed!'**
  String get quizCompleted;

  /// HSK level label
  ///
  /// In en, this message translates to:
  /// **'HSK Level {level}'**
  String hskLevelLabel(int level);

  /// Unit number label
  ///
  /// In en, this message translates to:
  /// **'Unit {number}'**
  String unitLabel(int number);

  /// Please login message for saved words
  ///
  /// In en, this message translates to:
  /// **'Please login to access your saved words'**
  String get pleaseLoginToAccessSavedWords;

  /// Login button
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get login;

  /// Search saved words placeholder
  ///
  /// In en, this message translates to:
  /// **'Search saved words...'**
  String get searchSavedWords;

  /// No words found message
  ///
  /// In en, this message translates to:
  /// **'No words found'**
  String get noWordsFound;

  /// No saved words yet message
  ///
  /// In en, this message translates to:
  /// **'No saved words yet'**
  String get noSavedWordsYet;

  /// Try different search term suggestion
  ///
  /// In en, this message translates to:
  /// **'Try a different search term'**
  String get tryDifferentSearchTerm;

  /// Start saving words suggestion
  ///
  /// In en, this message translates to:
  /// **'Start saving words while learning'**
  String get startSavingWords;

  /// Authentication required title
  ///
  /// In en, this message translates to:
  /// **'Authentication Required'**
  String get authenticationRequired;

  /// Error message title
  ///
  /// In en, this message translates to:
  /// **'Oops! Something went wrong'**
  String get oopsSomethingWentWrong;

  /// Need login message for saved words
  ///
  /// In en, this message translates to:
  /// **'You need to login to access saved words'**
  String get needLoginToAccessSavedWords;

  /// Go to login button
  ///
  /// In en, this message translates to:
  /// **'Go to Login'**
  String get goToLogin;

  /// Statistics label
  ///
  /// In en, this message translates to:
  /// **'Statistics'**
  String get statistics;

  /// Saved words statistics title
  ///
  /// In en, this message translates to:
  /// **'Saved Words Statistics'**
  String get savedWordsStatistics;

  /// Total saved label
  ///
  /// In en, this message translates to:
  /// **'Total Saved'**
  String get totalSaved;

  /// Need review label
  ///
  /// In en, this message translates to:
  /// **'Need Review'**
  String get needReview;

  /// Reviewed today label
  ///
  /// In en, this message translates to:
  /// **'Reviewed Today'**
  String get reviewedToday;

  /// All words filter label
  ///
  /// In en, this message translates to:
  /// **'All Words'**
  String get allWords;

  /// Recent filter label
  ///
  /// In en, this message translates to:
  /// **'Recent'**
  String get recent;

  /// History page title
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get history;

  /// No history yet message
  ///
  /// In en, this message translates to:
  /// **'No history yet'**
  String get noHistoryYet;

  /// Viewed words will appear message
  ///
  /// In en, this message translates to:
  /// **'Your viewed and searched words\nwill appear here'**
  String get viewedWordsWillAppearHere;

  /// Error loading history message
  ///
  /// In en, this message translates to:
  /// **'Error loading history'**
  String get errorLoadingHistory;

  /// Clear history button
  ///
  /// In en, this message translates to:
  /// **'Clear History'**
  String get clearHistory;

  /// Clear history confirmation message
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to clear all history?'**
  String get clearHistoryConfirmation;

  /// Select level to start subtitle
  ///
  /// In en, this message translates to:
  /// **'Select a level to start'**
  String get selectLevelToStart;

  /// Your quiz is ready message
  ///
  /// In en, this message translates to:
  /// **'Your Quiz is Ready!'**
  String get yourQuizIsReady;

  /// Strokes label
  ///
  /// In en, this message translates to:
  /// **'Strokes'**
  String get strokes;

  /// Strokes progress label
  ///
  /// In en, this message translates to:
  /// **'Strokes Progress'**
  String get strokesProgress;

  /// Draw on canvas instruction
  ///
  /// In en, this message translates to:
  /// **'Draw on the canvas to practice writing'**
  String get drawOnCanvasToPractice;

  /// Score my writing button
  ///
  /// In en, this message translates to:
  /// **'Score My Writing'**
  String get scoreMyWriting;

  /// Analyzing handwriting message
  ///
  /// In en, this message translates to:
  /// **'Analyzing your handwriting...'**
  String get analyzingYourHandwriting;

  /// Canvas not ready error
  ///
  /// In en, this message translates to:
  /// **'Canvas not ready'**
  String get canvasNotReady;

  /// Scoring failed title
  ///
  /// In en, this message translates to:
  /// **'Scoring Failed'**
  String get scoringFailed;

  /// Dismiss button
  ///
  /// In en, this message translates to:
  /// **'Dismiss'**
  String get dismiss;

  /// Radical label
  ///
  /// In en, this message translates to:
  /// **'Radical'**
  String get radical;

  /// Total strokes label
  ///
  /// In en, this message translates to:
  /// **'Total strokes'**
  String get totalStrokes;

  /// Swipe navigation hint
  ///
  /// In en, this message translates to:
  /// **'Swipe left/right to navigate'**
  String get swipeLeftRightToNavigate;

  /// Stroke order label
  ///
  /// In en, this message translates to:
  /// **'Stroke Order'**
  String get strokeOrder;

  /// Excellent score interpretation
  ///
  /// In en, this message translates to:
  /// **'Excellent'**
  String get scoringExcellent;

  /// Very good score interpretation
  ///
  /// In en, this message translates to:
  /// **'Very Good'**
  String get scoringVeryGood;

  /// Good score interpretation
  ///
  /// In en, this message translates to:
  /// **'Good'**
  String get scoringGood;

  /// Fair score interpretation
  ///
  /// In en, this message translates to:
  /// **'Fair'**
  String get scoringFair;

  /// Poor score interpretation
  ///
  /// In en, this message translates to:
  /// **'Poor'**
  String get scoringPoor;

  /// Missing one stroke penalty message
  ///
  /// In en, this message translates to:
  /// **'Missing 1 stroke'**
  String get missingOneStroke;

  /// Missing two strokes penalty message
  ///
  /// In en, this message translates to:
  /// **'Missing 2 strokes'**
  String get missingTwoStrokes;

  /// Missing N strokes penalty message
  ///
  /// In en, this message translates to:
  /// **'Missing {count} strokes'**
  String missingNStrokes(int count);

  /// Suggested questions section title in chat
  ///
  /// In en, this message translates to:
  /// **'Suggested Questions'**
  String get suggestedQuestions;

  /// AI chat feature: Quick response
  ///
  /// In en, this message translates to:
  /// **'Quick Response'**
  String get quickResponse;

  /// AI chat feature: Detailed grammar explanation
  ///
  /// In en, this message translates to:
  /// **'Detailed Grammar Explanation'**
  String get detailedGrammarExplanation;

  /// AI chat feature: Pronunciation support
  ///
  /// In en, this message translates to:
  /// **'Standard Pronunciation Support'**
  String get pronunciationSupport;

  /// Vocabulary HSK levels section title
  ///
  /// In en, this message translates to:
  /// **'Vocabulary HSK Levels'**
  String get vocabularyHskLevels;

  /// Number of levels available
  ///
  /// In en, this message translates to:
  /// **'{count} levels'**
  String levelsCount(int count);

  /// Number of words in vocabulary list
  ///
  /// In en, this message translates to:
  /// **'{count} words'**
  String wordsCount(int count);

  /// Filter/category: By level
  ///
  /// In en, this message translates to:
  /// **'By Level'**
  String get byLevel;

  /// Number of lessons
  ///
  /// In en, this message translates to:
  /// **'{count} lessons'**
  String lessonsCount(int count);

  /// Level assessment test title
  ///
  /// In en, this message translates to:
  /// **'Level Assessment Test'**
  String get levelAssessmentTest;

  /// TOCFL (Test of Chinese as a Foreign Language) label
  ///
  /// In en, this message translates to:
  /// **'TOCFL'**
  String get tocfl;

  /// Suggested questions label in chat
  ///
  /// In en, this message translates to:
  /// **'Suggested questions'**
  String get suggestedQuestion;

  /// Message displayed while exam details are loading
  ///
  /// In en, this message translates to:
  /// **'Loading exam details...'**
  String get loadingExamDetails;

  /// Button text to start the test again
  ///
  /// In en, this message translates to:
  /// **'Start the test again'**
  String get startTheTestAgain;

  /// Message displayed while the exam is being prepared
  ///
  /// In en, this message translates to:
  /// **'Preparing exam'**
  String get preparingExam;

  /// Indicates if the user can retry the exam
  ///
  /// In en, this message translates to:
  /// **'Can retry'**
  String get canRetry;

  /// Indicates that the exam can only be attempted once
  ///
  /// In en, this message translates to:
  /// **'Single attempt'**
  String get singleAttempt;

  /// Label for the content of the test
  ///
  /// In en, this message translates to:
  /// **'Test content'**
  String get testContent;

  /// Label for the number of tests available
  ///
  /// In en, this message translates to:
  /// **'Number of tests'**
  String get numberOfTests;

  /// A message indicating that the download has failed
  ///
  /// In en, this message translates to:
  /// **'Download failed'**
  String get downloadFail;

  /// Instruction to choose the correct word
  ///
  /// In en, this message translates to:
  /// **'Choose the correct word'**
  String get chooseTheCorrectWord;

  /// Instruction for fill gap questions
  ///
  /// In en, this message translates to:
  /// **'Fill in the gap with the correct word:'**
  String get fillInTheGapWithCorrectWord;

  /// Tooltip for part selector button
  ///
  /// In en, this message translates to:
  /// **'Select Part'**
  String get selectPart;

  /// Listening section label
  ///
  /// In en, this message translates to:
  /// **'Listening'**
  String get listeningSection;

  /// Reading section label
  ///
  /// In en, this message translates to:
  /// **'Reading'**
  String get readingSection;

  /// Part number label
  ///
  /// In en, this message translates to:
  /// **'Part {number}'**
  String part(int number);

  /// True or False quiz type
  ///
  /// In en, this message translates to:
  /// **'True or False'**
  String get trueOrFalse;

  /// Part 2 listening description
  ///
  /// In en, this message translates to:
  /// **'Match sentences with pictures'**
  String get matchSentencesWithPictures;

  /// Part 3 listening description
  ///
  /// In en, this message translates to:
  /// **'Match dialogues with pictures'**
  String get matchDialoguesWithPictures;

  /// Generic match pictures description
  ///
  /// In en, this message translates to:
  /// **'Match with pictures'**
  String get matchWithPictures;

  /// Choose sentence quiz instruction
  ///
  /// In en, this message translates to:
  /// **'Choose the right answer'**
  String get chooseTheRightAnswer;

  /// Fill gap part description
  ///
  /// In en, this message translates to:
  /// **'Fill in the gap'**
  String get fillInTheGapPart;

  /// Reading choose pictures instruction
  ///
  /// In en, this message translates to:
  /// **'Choose the right pictures'**
  String get chooseTheRightPictures;

  /// Reading choose sentences instruction
  ///
  /// In en, this message translates to:
  /// **'Choose the right sentences'**
  String get chooseTheRightSentences;

  /// Error message for unknown quiz type
  ///
  /// In en, this message translates to:
  /// **'Unknown quiz type'**
  String get unknownQuizType;

  /// Debug info for type adapter
  ///
  /// In en, this message translates to:
  /// **'Type adapter: {value}'**
  String typeAdapter(String value);

  /// Message when no more questions available
  ///
  /// In en, this message translates to:
  /// **'No more questions'**
  String get noMoreQuestions;

  /// Error message when picture options missing
  ///
  /// In en, this message translates to:
  /// **'No picture options available'**
  String get noPictureOptionsAvailable;

  /// Error message when sentence options missing
  ///
  /// In en, this message translates to:
  /// **'No sentence options available'**
  String get noSentenceOptionsAvailable;

  /// Button text to finish the exam
  ///
  /// In en, this message translates to:
  /// **'Finish Exam'**
  String get finishExam;

  /// Button text to go to next section
  ///
  /// In en, this message translates to:
  /// **'Next Section'**
  String get nextSection;

  /// A button to go back to the previous screen
  ///
  /// In en, this message translates to:
  /// **'No, go back'**
  String get noGoBack;

  /// Pronounce feature
  ///
  /// In en, this message translates to:
  /// **'Pronounce'**
  String get pronounce;

  /// Practice makes perfect message
  ///
  /// In en, this message translates to:
  /// **'Practice makes perfect'**
  String get practiceMakesPerfect;

  /// Score pronunciation header
  ///
  /// In en, this message translates to:
  /// **'Score pronunciation'**
  String get scorePronunciation;

  /// Analyze accuracy and fluency description
  ///
  /// In en, this message translates to:
  /// **'Analyze accuracy and fluency with AI'**
  String get analyzeAccuracyFluency;

  /// Watch people pronounce section
  ///
  /// In en, this message translates to:
  /// **'Watch people pronounce'**
  String get watchPeoplePronounce;

  /// Failed to initialize error message
  ///
  /// In en, this message translates to:
  /// **'Failed to initialize pronunciation engine'**
  String get failedToInitialize;

  /// No words available message
  ///
  /// In en, this message translates to:
  /// **'No words available'**
  String get noWordsAvailable;

  /// The number of minutes
  ///
  /// In en, this message translates to:
  /// **'{value} minutes'**
  String xminutes(int value);

  /// Label showing the current question number
  ///
  /// In en, this message translates to:
  /// **'Question {number}'**
  String questionNumber(Object number);

  /// Button text to finish the quiz
  ///
  /// In en, this message translates to:
  /// **'Finish Quiz'**
  String get finishQuiz;

  /// Instruction to choose the correct answer
  ///
  /// In en, this message translates to:
  /// **'Choose the correct answer'**
  String get chooseTheCorrectAnswer;

  /// Message showing the correct answer
  ///
  /// In en, this message translates to:
  /// **'The correct answer is {answer}.'**
  String theCorrectAnswerIs(Object answer);

  /// Message showing the correct answer for picture quiz
  ///
  /// In en, this message translates to:
  /// **'The correct answer is picture {number}.'**
  String theCorrectAnswerIsPicture(Object number);

  /// Message showing the correct answer option number
  ///
  /// In en, this message translates to:
  /// **'The correct answer is option {number}.'**
  String theCorrectAnswerIsOption(Object number);

  /// True answer option
  ///
  /// In en, this message translates to:
  /// **'True'**
  String get trueAnswer;

  /// False answer option
  ///
  /// In en, this message translates to:
  /// **'False'**
  String get falseAnswer;

  /// Label for attempts statistic
  ///
  /// In en, this message translates to:
  /// **'Attempts'**
  String get attempts;

  /// Instruction to choose the correct sentence
  ///
  /// In en, this message translates to:
  /// **'Choose the correct sentence:'**
  String get chooseTheCorrectSentence;

  /// Instruction to fill in the gap
  ///
  /// In en, this message translates to:
  /// **'Fill in the gap with the correct word:'**
  String get fillInTheGap;

  /// Title for mock exam
  ///
  /// In en, this message translates to:
  /// **'Mock Exam'**
  String get mockExamTitle;

  /// Title for real mock exam
  ///
  /// In en, this message translates to:
  /// **'Real Mock Exam'**
  String get realMockExamTitle;

  /// Title for login required dialog
  ///
  /// In en, this message translates to:
  /// **'Login Required'**
  String get loginRequired;

  /// Message for login required for exam
  ///
  /// In en, this message translates to:
  /// **'You need to login to access this exam'**
  String get loginRequiredForExam;

  /// Message for login required for specific exam number
  ///
  /// In en, this message translates to:
  /// **'You need to login to take exam #{examNumber}'**
  String loginRequiredForExamNumber(String examNumber);

  /// Button text to go back
  ///
  /// In en, this message translates to:
  /// **'Go Back'**
  String get goBackButton;

  /// Title when exam is completed
  ///
  /// In en, this message translates to:
  /// **'Exam Completed'**
  String get examCompleted;

  /// Dialog title for switching part
  ///
  /// In en, this message translates to:
  /// **'Switch Part?'**
  String get switchPart;

  /// Message confirming part switch
  ///
  /// In en, this message translates to:
  /// **'Your progress in the current part will be saved. Do you want to switch to another part?'**
  String get switchPartMessage;

  /// Button text to confirm switch
  ///
  /// In en, this message translates to:
  /// **'Switch'**
  String get switchE;

  /// Label for current part/section
  ///
  /// In en, this message translates to:
  /// **'Current'**
  String get current;

  /// Description for listening section
  ///
  /// In en, this message translates to:
  /// **'Test your listening comprehension skills'**
  String get testListeningComprehension;

  /// Description for reading section
  ///
  /// In en, this message translates to:
  /// **'Test your reading comprehension skills'**
  String get testReadingComprehension;

  /// Button text to start a section
  ///
  /// In en, this message translates to:
  /// **'Start {section}'**
  String startSection(String section);

  /// Message showing incorrect answer with correct one
  ///
  /// In en, this message translates to:
  /// **'Incorrect! The correct answer is {answer}'**
  String incorrectTheCorrectAnswerIs(String answer);

  /// Generic question label
  ///
  /// In en, this message translates to:
  /// **'Question'**
  String get questionLabel;

  /// Error message when exam has no sections
  ///
  /// In en, this message translates to:
  /// **'No sections available in this exam'**
  String get noSectionsAvailable;

  /// Error message for invalid section index
  ///
  /// In en, this message translates to:
  /// **'Invalid section index: {current} / {total}'**
  String invalidSectionIndex(int current, int total);

  /// Error message when section has no questions
  ///
  /// In en, this message translates to:
  /// **'No questions available in section: {section}'**
  String noQuestionsInSection(String section);

  /// Message displayed when no section is available
  ///
  /// In en, this message translates to:
  /// **'No section available'**
  String get noSectionAvailable;

  /// Message indicating that new content will be available later
  ///
  /// In en, this message translates to:
  /// **'Check back later for new content'**
  String get checkBackLaterForNewContent;

  /// Instruction to select true or false
  ///
  /// In en, this message translates to:
  /// **'Select true or false'**
  String get selectTrueOrFalse;

  /// Instruction to choose the correct image
  ///
  /// In en, this message translates to:
  /// **'Choose the correct image'**
  String get chooseTheCorrectImage;

  /// Instruction to select the correct sentence
  ///
  /// In en, this message translates to:
  /// **'Select the correct sentence'**
  String get selectCorrectSentence;

  /// Instruction to complete the blank
  ///
  /// In en, this message translates to:
  /// **'Complete the blank'**
  String get completeTheBlank;

  /// Instruction to match pairs correctly
  ///
  /// In en, this message translates to:
  /// **'Match pair correctly'**
  String get matchPairCorrectly;

  /// Instruction to choose one answer
  ///
  /// In en, this message translates to:
  /// **'Choose one answer'**
  String get chooseOneAnswer;

  /// Label for reading exercise section
  ///
  /// In en, this message translates to:
  /// **'Reading Exercise'**
  String get readingExercise;

  /// Number of exam sets
  ///
  /// In en, this message translates to:
  /// **'{count} sets'**
  String sets(int count);

  /// Total time for exam
  ///
  /// In en, this message translates to:
  /// **'Time: {minutes} mins'**
  String totalTimeI(int minutes);

  /// Label for note button or empty note placeholder
  ///
  /// In en, this message translates to:
  /// **'Note'**
  String get note;

  /// Snackbar text shown when a note is deleted
  ///
  /// In en, this message translates to:
  /// **'Note deleted'**
  String get noteDeleted;

  /// Snackbar text shown when a note is saved
  ///
  /// In en, this message translates to:
  /// **'Note saved'**
  String get noteSaved;

  /// Label for synonym section
  ///
  /// In en, this message translates to:
  /// **'Synonym'**
  String get synonym;

  /// Label for antonym section
  ///
  /// In en, this message translates to:
  /// **'Antonym'**
  String get antonym;

  /// Label for image section
  ///
  /// In en, this message translates to:
  /// **'Image'**
  String get image;

  /// Button to change image
  ///
  /// In en, this message translates to:
  /// **'Change image'**
  String get changeImage;

  /// Label for sets
  ///
  /// In en, this message translates to:
  /// **'Sets:'**
  String get setsLabel;

  /// Button label to download dictionary
  ///
  /// In en, this message translates to:
  /// **'Download Dictionary'**
  String get downloadDictionary;

  /// Title shown when dictionary is not downloaded
  ///
  /// In en, this message translates to:
  /// **'Dictionary Not Downloaded'**
  String get dictionaryNotDownloadedTitle;

  /// Message prompting user to download the dictionary
  ///
  /// In en, this message translates to:
  /// **'Download the dictionary to view word details, examples and grammar'**
  String get dictionaryNotDownloadedMessage;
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
      <String>['en', 'ja', 'vi', 'zh'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'ja':
      return AppLocalizationsJa();
    case 'vi':
      return AppLocalizationsVi();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
