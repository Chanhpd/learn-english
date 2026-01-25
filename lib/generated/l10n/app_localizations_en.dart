// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get myName => 'My name';

  @override
  String get hello => 'Hello! 👋';

  @override
  String get whatToLearnToday => 'What shall we learn today?';

  @override
  String get continueLearning => 'Continue learning! 🚀';

  @override
  String get dailyProgressMessage => 'You have completed 3/5 lessons today';

  @override
  String get continueButton => 'Continue';

  @override
  String get quickActions => 'Quick Actions';

  @override
  String get vocabularyCount => '120 words';

  @override
  String get pronunciation => 'Pronunciation';

  @override
  String get pronunciationCount => '8 lessons';

  @override
  String get weeklyProgress => 'Weekly Progress';

  @override
  String get weeklyProgressCount => '5/7 days';

  @override
  String get learningTime => 'Learning time: 2h 30p';

  @override
  String get goal => 'Goal: 3h 30p';

  @override
  String get recentLessons => 'Recent Lessons';

  @override
  String get seeAll => 'See all';

  @override
  String get unit1Greetings => 'Unit 1: Greetings';

  @override
  String get unit2Family => 'Unit 2: Family';

  @override
  String get home => 'Home';

  @override
  String get learning => 'Learning';

  @override
  String get practice => 'Practice';

  @override
  String get game => 'Game';

  @override
  String get learningPage => 'Learning';

  @override
  String get practicePage => 'Practice';

  @override
  String get gamePage => 'Game';

  @override
  String get profilePage => 'Profile';

  @override
  String get inDevelopment => 'In development...';

  @override
  String get englishLearning => 'English Learning';

  @override
  String get easyEnglishLearning => 'Learn English easily';

  @override
  String get unlockPrevious => 'Complete previous modules to unlock';

  @override
  String get listening => 'Listening';

  @override
  String get speaking => 'Speaking';

  @override
  String get reading => 'Reading';

  @override
  String get writing => 'Writing';

  @override
  String get overallProgress => 'Overall Progress';

  @override
  String get totalLessons => 'Lessons';

  @override
  String get timeSpent => 'Time';

  @override
  String get currentStreak => 'Streak';

  @override
  String get streak => 'Streak';

  @override
  String get skillModules => 'Skill Modules';

  @override
  String get selectSkill =>
      'Select a skill to practice and improve your English';

  @override
  String get locked => 'Locked';

  @override
  String get completedLessons => 'Completed';

  @override
  String get listeningDesc => 'Improve comprehension through audio content';

  @override
  String get speakingDesc => 'Practice pronunciation and conversation';

  @override
  String get readingDesc => 'Enhance reading comprehension skills';

  @override
  String get writingDesc => 'Develop writing and grammar abilities';

  @override
  String get vocabulary => 'Vocabulary';

  @override
  String get searchVocabulary => 'Search vocabulary...';

  @override
  String get all => 'All';

  @override
  String get favorites => 'Favorites';

  @override
  String get retry => 'Retry';

  @override
  String get tryAgain => 'Try Again';

  @override
  String get keyFeatures => 'Key Features';

  @override
  String get startLearning => 'Start Learning';

  @override
  String get continueee => 'Continue';

  @override
  String get register => 'Register';

  @override
  String get dontHaveAccount => 'Don\'t have an account? ';

  @override
  String get alreadyHaveAccount => 'Already have an account? ';

  @override
  String get forgetPassword => 'Forget Password';

  @override
  String get resetPassword => 'Reset Password';

  @override
  String get rememberMe => 'Remember Me';

  @override
  String get noAccountYet => 'No account yet? ';

  @override
  String get registerNow => 'Register now';

  @override
  String get email => 'Email';

  @override
  String get password => 'Password';

  @override
  String get confirmPassword => 'Confirm Password';

  @override
  String get fullName => 'Full Name';

  @override
  String get emailPlaceholder => 'example@gmail.com';

  @override
  String get passwordPlaceholder => '••••••••';

  @override
  String get namePlaceholder => 'John Doe';

  @override
  String get loginTitle => 'Login';

  @override
  String get registerTitle => 'Create Account';

  @override
  String get startJourney => 'Start your Chinese learning journey';

  @override
  String get agreeWith => 'I agree with ';

  @override
  String get termsOfService => 'Terms of Service';

  @override
  String get and => ' and ';

  @override
  String get privacyPolicy => 'Privacy Policy';

  @override
  String get alreadyHaveAccountQ => 'Already have an account? ';

  @override
  String get loginNow => 'Login';

  @override
  String loginSuccess(String userName) {
    return 'Login successful! Welcome $userName';
  }

  @override
  String registerSuccess(String userName) {
    return 'Registration successful! Welcome $userName';
  }

  @override
  String get pleaseFillEmail => 'Please enter your email';

  @override
  String get invalidEmail => 'Invalid email format';

  @override
  String get pleaseFillPassword => 'Please enter your password';

  @override
  String get passwordTooShort => 'Password must be at least 6 characters';

  @override
  String get pleaseFillName => 'Please enter your name';

  @override
  String get nameTooShort => 'Name must be at least 2 characters';

  @override
  String get pleaseFillConfirmPassword => 'Please confirm your password';

  @override
  String get passwordMismatch => 'Passwords do not match';

  @override
  String get incorrectCredentials => 'Incorrect email or password';

  @override
  String get emailAlreadyExists => 'This email is already registered';

  @override
  String get pleaseAcceptTerms => 'Please accept the terms of service';

  @override
  String errorOccurred(String error) {
    return 'An error occurred: $error';
  }

  @override
  String get loginWithGoogle => 'Google';

  @override
  String get loginWithFacebook => 'Facebook';

  @override
  String get orLoginWith => 'Or login with';

  @override
  String get orRegisterWith => 'Or register with';

  @override
  String googleLoginFailed(String error) {
    return 'Google login failed: $error';
  }

  @override
  String facebookLoginFailed(String error) {
    return 'Facebook login failed: $error';
  }

  @override
  String googleRegisterFailed(String error) {
    return 'Google registration failed: $error';
  }

  @override
  String facebookRegisterFailed(String error) {
    return 'Facebook registration failed: $error';
  }

  @override
  String get learnChineseEasily => 'Learn Chinese Easily';

  @override
  String get studyChinese => '学习中文';

  @override
  String get passwordNotMatch => 'Passwords do not match';

  @override
  String get logout => 'Logout';

  @override
  String get logoutConfirm => 'Are you sure you want to logout?';

  @override
  String get logoutSuccess => 'Logout successful';

  @override
  String get editProfile => 'Edit Profile';

  @override
  String get updatePersonalInfo => 'Update personal information';

  @override
  String get language => 'Language';

  @override
  String get vietnamese => 'Vietnamese';

  @override
  String get notifications => 'Notifications';

  @override
  String get manageNotifications => 'Manage your notifications';

  @override
  String get security => 'Security';

  @override
  String get changePasswordAndSecurity => 'Change password, account security';

  @override
  String get helpAndSupport => 'Help & Support';

  @override
  String get faqAndContact => 'FAQ, contact';

  @override
  String get aboutApp => 'About App';

  @override
  String get version => 'Version 1.0.0';

  @override
  String memberSince(String date) {
    return 'Member since $date';
  }

  @override
  String get wordsLearned => 'Words Learned';

  @override
  String get streakDays => 'Streak Days';

  @override
  String get points => 'Points';

  @override
  String get cannotLoadUser => 'Cannot load user information';

  @override
  String get cannotOpenLink => 'Cannot open link';

  @override
  String get myLists => 'My Lists';

  @override
  String get dailyWords => 'Daily Words';

  @override
  String get learningCategories => 'Learning Categories';

  @override
  String get welcomeToLanGeek => 'Welcome to LanGeek!';

  @override
  String get startYourLearningJourney => 'Start your learning journey';

  @override
  String get myList => 'My List';

  @override
  String savedWords(int count) {
    return '$count words';
  }

  @override
  String get dailyVocabulary => 'Daily Vocabulary';

  @override
  String newWords(int count) {
    return '$count new words';
  }

  @override
  String get recommended => 'Recommended';

  @override
  String get startLearnChinese => 'Start learning Chinese\nright now';

  @override
  String get start => 'Start';

  @override
  String get basedOnLevel => 'Based On Level';

  @override
  String get levelTest => 'Level Test';

  @override
  String get mostPopular => 'Most Popular';

  @override
  String get topicBased => 'Topic Based';

  @override
  String get textbooks => 'Textbooks';

  @override
  String get categorizedList => 'Categorized List';

  @override
  String lessons(int count) {
    return '$count Lessons';
  }

  @override
  String get changeLanguage => 'Change Language';

  @override
  String get languageChanged => 'Language changed successfully';

  @override
  String get english => 'English';

  @override
  String get listOfRadicals => 'List of Radicals';

  @override
  String get sortBy => 'Sort by';

  @override
  String get allCharacters => 'All';

  @override
  String get learned => 'Learned';

  @override
  String get notLearned => 'Not Learned';

  @override
  String get favorite => 'Favorite';

  @override
  String get defaultOrder => 'Default order';

  @override
  String get strokeCount => 'Stroke count';

  @override
  String get alphabetical => 'Alphabetical';

  @override
  String get searchCharacterPlaceholder =>
      'Search character, pinyin, meaning...';

  @override
  String get selectHskLevel => 'Select HSK level';

  @override
  String get hskLevel1 => 'HSK 1';

  @override
  String get hskLevel2 => 'HSK 2';

  @override
  String get hskLevel3 => 'HSK 3';

  @override
  String get hskLevel4 => 'HSK 4';

  @override
  String get hskLevel5 => 'HSK 5';

  @override
  String get hskLevel6 => 'HSK 6';

  @override
  String get levelDescription1 => 'Basic - 150 words';

  @override
  String get levelDescription2 => 'Elementary - 300 words';

  @override
  String get levelDescription3 => 'Lower Intermediate - 600 words';

  @override
  String get levelDescription4 => 'Intermediate - 1200 words';

  @override
  String get levelDescription5 => 'Upper Intermediate - 2500 words';

  @override
  String get levelDescription6 => 'Advanced - 5000+ words';

  @override
  String get noCharactersFound => 'No characters found';

  @override
  String get errorLoadingCharacters => 'Error loading characters';

  @override
  String strokesCount(int count) {
    return '$count strokes';
  }

  @override
  String changeLanguagePrompt(String language) {
    return 'Change language to $language?';
  }

  @override
  String get appName => 'NihaoBuddy';

  @override
  String greetingUser(String userName) {
    return 'Hi, $userName! Let\'s learn!';
  }

  @override
  String get dailyLesson => 'Daily Lesson';

  @override
  String unlockLesson(String lessonName) {
    return 'Unlock \"$lessonName\"';
  }

  @override
  String get unit1Greeting => 'Unit 1: Greetings!';

  @override
  String get startLesson => 'Start Lesson';

  @override
  String get practiceZone => 'Practice Zone';

  @override
  String get characters => 'Characters';

  @override
  String get quiz => 'Quiz';

  @override
  String get exam => 'Exam';

  @override
  String get viewAll => 'View all';

  @override
  String get mockExam => 'Mock Exam';

  @override
  String get practiceExamEnvironment => 'Practice exam environment';

  @override
  String get realMockExam => 'Real Mock Exam';

  @override
  String get simulatedRealExamEnvironment => 'Simulated real exam environment';

  @override
  String get newChineseExams => 'New Chinese Exams';

  @override
  String get latestExamFormat =>
      'Latest exam format with comprehensive questions';

  @override
  String get progressOverview => 'Progress Overview';

  @override
  String skillsFluent(int percent) {
    return 'Skills: $percent% Fluent';
  }

  @override
  String streakDaysCount(int days) {
    return 'Streak: $days Days';
  }

  @override
  String get friendsActivity => 'Friends\' Activity';

  @override
  String friendCompletedLesson(String friendName, String lessonName) {
    return '$friendName completed \'$lessonName\'!';
  }

  @override
  String get grammar => 'Grammar';

  @override
  String get grammarSubtitle => 'Ngữ Pháp';

  @override
  String get vocabularySubtitle => 'Từ Vựng';

  @override
  String get pronunciationSubtitle => 'Phát âm';

  @override
  String get expressions => 'Expressions';

  @override
  String get expressionsSubtitle => 'Cụm từ';

  @override
  String get readingSubtitle => 'Đọc';

  @override
  String get startQuiz => 'Start Quiz';

  @override
  String get questions => 'Questions';

  @override
  String minutes(int count) {
    return '$count mins';
  }

  @override
  String get question => 'Question';

  @override
  String get ofPreposition => 'of';

  @override
  String get skip => 'Skip';

  @override
  String get continueText => 'Continue';

  @override
  String get exit => 'Exit';

  @override
  String get cancel => 'Cancel';

  @override
  String get exitConfirmation =>
      'Are you sure you want to exit the quiz? Your progress will be lost.';

  @override
  String get yourScore => 'Your Score';

  @override
  String get correct => 'Correct';

  @override
  String get incorrect => 'Incorrect';

  @override
  String get skipped => 'Skipped';

  @override
  String get total => 'Total';

  @override
  String get backToHome => 'Back to Home';

  @override
  String get reviewAnswers => 'Review Answers';

  @override
  String get quizHub => 'Quiz Hub';

  @override
  String get challengeYourself => 'Challenge Yourself!';

  @override
  String get testYourKnowledge => 'Test your knowledge with various quiz types';

  @override
  String get yourProgress => 'Your Progress';

  @override
  String get radicalQuiz => 'Radical Quiz';

  @override
  String get radicalQuizDesc => 'Test Chinese radicals';

  @override
  String get hskExams => 'HSK Exams';

  @override
  String get hskExamsDesc => 'Practice HSK by level';

  @override
  String get readingTests => 'Reading Tests';

  @override
  String get readingTestsDesc => 'Practice Chinese reading comprehension';

  @override
  String get listeningTests => 'Listening Tests';

  @override
  String get listeningTestsDesc => 'Practice Chinese listening';

  @override
  String get mockExams => 'Mock Exams';

  @override
  String get mockExamsDesc => 'HSK practice tests';

  @override
  String get realMockExams => 'Real Mock Exams';

  @override
  String get realMockExamsDesc => 'Actual HSK tests';

  @override
  String get exams => 'exams';

  @override
  String get vocabularyQuiz => 'Vocabulary Quiz';

  @override
  String get vocabularyQuizDesc => 'Test your vocabulary';

  @override
  String get grammarQuiz => 'Grammar Quiz';

  @override
  String get grammarQuizDesc => 'Test grammar rules';

  @override
  String get listeningQuiz => 'Listening Quiz';

  @override
  String get listeningQuizDesc => 'Test listening skills';

  @override
  String get comingSoon => 'Coming Soon';

  @override
  String get comingSoonMessage => 'This feature is coming soon';

  @override
  String get ok => 'OK';

  @override
  String get completed => 'Completed';

  @override
  String get bestScore => 'Best Score';

  @override
  String get totalTime => 'Total Time';

  @override
  String get vocabularyLearning => 'Vocabulary Learning';

  @override
  String get searchResults => 'search results';

  @override
  String get noVocabularyFound => 'No vocabulary found';

  @override
  String get tryDifferentSearch => 'Try a different search term or level';

  @override
  String get tapToChangeLevel => 'Tap to change level';

  @override
  String get level => 'Level';

  @override
  String get topics => 'Topics';

  @override
  String get searchTopics => 'Search topics...';

  @override
  String get noTopicsFound => 'No topics found';

  @override
  String get clearSearch => 'Clear search';

  @override
  String get vocabularyLevelPageTitle => 'Based On Level';

  @override
  String get noLevelsFound => 'No levels found';

  @override
  String get hsk1Description => 'Basic - 150 essential words';

  @override
  String get hsk2Description => 'Elementary - 300 everyday communication words';

  @override
  String get hsk3Description => 'Lower Intermediate - 600 common words';

  @override
  String get hsk4Description => 'Intermediate - 1200 advanced words';

  @override
  String get hsk5Description => 'Upper Intermediate - 2500 specialized words';

  @override
  String get hsk6Description => 'Advanced - 5000+ complex words';

  @override
  String topicVocabulary(int topicId) {
    return 'Topic $topicId Vocabulary';
  }

  @override
  String hskVocabulary(String level) {
    return 'HSK $level Vocabulary';
  }

  @override
  String get review => 'Review';

  @override
  String get flashcard => 'Flashcard';

  @override
  String get spelling => 'Spelling';

  @override
  String get questionMode => 'Question';

  @override
  String get partOfSpeech => 'Part of Speech';

  @override
  String get traditional => 'Traditional';

  @override
  String get strokeCountLabel => 'Strokes';

  @override
  String get example => 'Example';

  @override
  String noVocabularyForTopic(String topicName) {
    return 'No vocabulary for topic $topicName';
  }

  @override
  String get definition => 'Definition';

  @override
  String get chooseFlashcardMode => 'Choose Flashcard Mode';

  @override
  String get wordFirstMode => 'Word-First Mode';

  @override
  String get displayEnglishFirst => 'Display English word first';

  @override
  String get meaningFirstMode => 'Meaning-First Mode';

  @override
  String get displayVietnameseFirst => 'Display Vietnamese meaning first';

  @override
  String get exitLesson => 'Exit Lesson?';

  @override
  String get exitLessonMessage =>
      'Your learning progress will not be saved. Are you sure you want to exit?';

  @override
  String get accuracy => 'Accuracy';

  @override
  String get wrong => 'Wrong';

  @override
  String get learnAgain => 'Learn Again';

  @override
  String get tapToViewDefinition => 'Tap to view definition';

  @override
  String get aiTutor => 'AI Tutor';

  @override
  String get chatHistory => 'Chat History';

  @override
  String get clearConversation => 'Clear Conversation';

  @override
  String get clearConversationConfirm =>
      'Are you sure you want to clear this conversation?';

  @override
  String get clear => 'Clear';

  @override
  String get typeMessage => 'Type your message...';

  @override
  String get welcomeToAiTutor => 'Welcome to AI Tutor';

  @override
  String get aiTutorDescription =>
      'Ask me anything about Chinese language!\nI can help you with vocabulary, grammar, and more.';

  @override
  String get noHistory => 'No chat history yet';

  @override
  String get startChatting =>
      'Start chatting with the AI tutor to see your history here';

  @override
  String get deleteChat => 'Delete Chat';

  @override
  String get deleteChatConfirm => 'Are you sure you want to delete this chat?';

  @override
  String get delete => 'Delete';

  @override
  String get clearAllHistory => 'Clear All History';

  @override
  String get clearAllHistoryConfirm =>
      'Are you sure you want to clear all chat history? This action cannot be undone.';

  @override
  String get clearAll => 'Clear All';

  @override
  String get loading => 'Loading...';

  @override
  String get multipleChoice => 'Multiple Choice';

  @override
  String get options => 'options';

  @override
  String get selectCorrectMeaning => 'Select the correct meaning';

  @override
  String get confirm => 'Confirm';

  @override
  String get seeResults => 'See Results';

  @override
  String get nextQuestion => 'Next Question';

  @override
  String get exitQuizConfirmation =>
      'Are you sure you want to exit? Your progress will be lost.';

  @override
  String get time => 'Time';

  @override
  String get done => 'Done';

  @override
  String get learnedWords => 'Learned Words';

  @override
  String get notLearnedYet => 'Not Learned Yet';

  @override
  String get progressSaved => 'Progress Saved';

  @override
  String get mondayShort => 'Mon';

  @override
  String get tuesdayShort => 'Tue';

  @override
  String get wednesdayShort => 'Wed';

  @override
  String get thursdayShort => 'Thu';

  @override
  String get fridayShort => 'Fri';

  @override
  String get saturdayShort => 'Sat';

  @override
  String get sundayShort => 'Sun';

  @override
  String get oneStepADay => 'One step a day';

  @override
  String onlineMinutes(int minutes) {
    return 'Online $minutes minutes';
  }

  @override
  String get examDetails => 'Exam Details';

  @override
  String get examInformation => 'Exam Information';

  @override
  String get completeExamDetails => 'Complete all sections to finish the exam';

  @override
  String get totalQuestionsLabel => 'Total Questions';

  @override
  String get durationLabel => 'Duration';

  @override
  String minutesValue(Object count) {
    return '$count minutes';
  }

  @override
  String get examSections => 'Exam Sections';

  @override
  String questionsAndMinutes(Object minutes, Object questions) {
    return '$questions questions • $minutes min';
  }

  @override
  String get startExam => 'Start Exam';

  @override
  String get listeningSectionTitle => 'Listening Section';

  @override
  String get listeningSectionInstructions =>
      'Listen carefully and answer the questions';

  @override
  String get readingSectionTitle => 'Reading Section';

  @override
  String get readingSectionInstructions =>
      'Read carefully and answer the questions';

  @override
  String get exitExam => 'Exit Exam';

  @override
  String get exitExamMessage =>
      'Are you sure you want to exit? Your progress will be lost.';

  @override
  String get timesUp => 'Time\'s Up!';

  @override
  String get submitExam => 'Submit Exam';

  @override
  String get timeExpiredMessage =>
      'Time has expired. Your exam will be submitted automatically.';

  @override
  String answeredQuestionsCount(Object count, Object total) {
    return 'You have answered $count out of $total questions';
  }

  @override
  String unansweredQuestionsWarning(Object count) {
    return 'You have $count unanswered questions. Do you want to continue?';
  }

  @override
  String get confirmSubmitExam => 'Are you sure you want to submit?';

  @override
  String get continueExamButton => 'Continue';

  @override
  String get viewResults => 'View Results';

  @override
  String get submit => 'Submit';

  @override
  String get errorLoadingExam => 'Error loading exam';

  @override
  String get goBack => 'Go Back';

  @override
  String get congratulations => 'Congratulations!';

  @override
  String get goodEffort => 'Good Effort!';

  @override
  String get youPassedExam => 'You passed the exam!';

  @override
  String get keepPracticing => 'Keep practicing to improve';

  @override
  String get score => 'Score';

  @override
  String get totalTimeLabel => 'Total Time';

  @override
  String get swipeToContinue => 'Swipe to continue';

  @override
  String totalQuestions(Object count) {
    return '$count Questions';
  }

  @override
  String duration(Object minutes) {
    return '$minutes min';
  }

  @override
  String sectionsCount(Object count) {
    return '$count Sections';
  }

  @override
  String get hskExam => 'HSK Exam';

  @override
  String get examSubtitle => 'Select an exam to start';

  @override
  String get hskExamDescription => 'Official HSK format exams';

  @override
  String get errorLoadingExams => 'Error loading exams';

  @override
  String get hsk1RealMockExam => 'HSK 1 Real Mock Exam';

  @override
  String get hsk1MockExams => 'HSK 1 Mock Exams';

  @override
  String get noExamsAvailable => 'No exams available';

  @override
  String get downloadingExamContent => 'Downloading exam content...';

  @override
  String get error => 'Error';

  @override
  String get progressLabel => 'Progress';

  @override
  String get levelLabel => 'Level';

  @override
  String get downloadAndStart => 'Download and Start';

  @override
  String get continueExam => 'Continue Exam';

  @override
  String get youAreAboutToStart => 'You are about to start';

  @override
  String get profile => 'Profile';

  @override
  String get account => 'Account';

  @override
  String get achievements => 'Achievements';

  @override
  String get statistical => 'Statistical';

  @override
  String get learningProgress => 'Learning Progress';

  @override
  String get averageExamScore => 'Average Exam Score';

  @override
  String get memorize => 'Memorize';

  @override
  String get supportUs => 'Support us';

  @override
  String get other => 'Other';

  @override
  String get shareApp => 'Share the app with friends';

  @override
  String get suggestions => 'Suggestions for better application';

  @override
  String get rateApp => 'Rate our app 5 stars';

  @override
  String get webVersion => 'Hanzii version web';

  @override
  String get devicesManager => 'Devices manager';

  @override
  String get signOut => 'Sign out';

  @override
  String get signOutConfirmation => 'Are you sure you want to sign out?';

  @override
  String get noAchievements => 'No achievements yet';

  @override
  String get completedReview => 'You have successfully completed the review!';

  @override
  String get reviewMode => 'Review';

  @override
  String get flashcardPractice => 'Flashcard Practice';

  @override
  String get spellingPractice => 'Spelling Practice';

  @override
  String get quizMode => 'Quiz';

  @override
  String get completedReviewMode => 'Completed Review!';

  @override
  String get premiumUpgrade => 'Premium';

  @override
  String get premiumMessage =>
      'To review lessons, upgrade your subscription...';

  @override
  String get fillInBlankInstruction =>
      'Fill in the blank with the correct word.';

  @override
  String get next => 'Next →';

  @override
  String get spellingTitle => 'Spelling';

  @override
  String get enterWord => 'Enter word...';

  @override
  String get showHint => 'Show hint';

  @override
  String get hideHint => 'Hide hint';

  @override
  String get hint => 'Hint';

  @override
  String get check => 'Check';

  @override
  String get checking => 'Checking...';

  @override
  String get viewResult => 'View result';

  @override
  String get reviewResult => 'Review result';

  @override
  String get correctLabel => 'Correct';

  @override
  String get wrongLabel => 'Wrong';

  @override
  String get yourAnswer => 'Your answer: ';

  @override
  String get correctAnswer => 'Correct answer: ';

  @override
  String get youEntered => 'You entered: ';

  @override
  String get empty => '(empty)';

  @override
  String get fillInBlankType => 'Fill in the blank';

  @override
  String get intermediate => 'Intermediate';

  @override
  String get quizResult => 'Quiz result';

  @override
  String get youSelected => 'You selected: ';

  @override
  String get studyMethods => 'Study Methods';

  @override
  String get listeningExam => 'Listening';

  @override
  String get readingExam => 'Reading';

  @override
  String get vocabTraining => 'Vocab training';

  @override
  String get realMockExamType => 'Real Mock exam';

  @override
  String get mockExamsType => 'Mock Exams';

  @override
  String get incorrectAnswers => 'Incorrect answers';

  @override
  String get onlineLessons => 'Online Lessons';

  @override
  String comingSoonFeature(String feature) {
    return '$feature feature is under development and will be available soon!';
  }

  @override
  String setsCount(int count) {
    return '$count Sets';
  }

  @override
  String get availableLists => 'Available Lists';

  @override
  String get searchVocabularyPlaceholder => 'Search vocabulary...';

  @override
  String get masterYourWords => 'Master your HSK & TOCFL words';

  @override
  String get filterBy => 'Filter by';

  @override
  String get allLevels => 'All Levels';

  @override
  String get hskLevelsOnly => 'HSK Levels Only';

  @override
  String get tocflLevelsOnly => 'TOCFL Levels Only';

  @override
  String get exitQuiz => 'Exit Quiz?';

  @override
  String get progressWillBeLost => 'Your progress will be lost.';

  @override
  String get searchPlaceholder => 'Search';

  @override
  String get recentSearches => 'Recent searches';

  @override
  String get clearButton => 'Clear';

  @override
  String get noResultsFound => 'No results found';

  @override
  String get tryDifferentKeywords => 'Try different keywords';

  @override
  String get searchAcrossVocabulary => 'Search across all vocabulary';

  @override
  String get hskTocflAndMore => 'HSK, TOCFL, and more';

  @override
  String get newBadge => 'New';

  @override
  String get chooseWhatYouHear => 'Choose what you hear';

  @override
  String get whichWordMeans => 'Which word means:';

  @override
  String get continueQuiz => 'Continue';

  @override
  String get tryAgainButton => 'Try Again';

  @override
  String get selectHSKLevel => 'Select HSK Level';

  @override
  String get selectTOCFLLevel => 'Select TOCFL Level';

  @override
  String get allTOCFLLevels => 'All TOCFL Levels';

  @override
  String get words => 'words';

  @override
  String get autoPlay => 'Auto Play';

  @override
  String get stop => 'Stop';

  @override
  String get reviewQuiz => 'Review Quiz';

  @override
  String get unitReviewQuiz => 'Unit Review Quiz';

  @override
  String get quizCompleted => 'Quiz Completed!';

  @override
  String hskLevelLabel(int level) {
    return 'HSK Level $level';
  }

  @override
  String unitLabel(int number) {
    return 'Unit $number';
  }

  @override
  String get pleaseLoginToAccessSavedWords =>
      'Please login to access your saved words';

  @override
  String get login => 'Login';

  @override
  String get searchSavedWords => 'Search saved words...';

  @override
  String get noWordsFound => 'No words found';

  @override
  String get noSavedWordsYet => 'No saved words yet';

  @override
  String get tryDifferentSearchTerm => 'Try a different search term';

  @override
  String get startSavingWords => 'Start saving words while learning';

  @override
  String get authenticationRequired => 'Authentication Required';

  @override
  String get oopsSomethingWentWrong => 'Oops! Something went wrong';

  @override
  String get needLoginToAccessSavedWords =>
      'You need to login to access saved words';

  @override
  String get goToLogin => 'Go to Login';

  @override
  String get statistics => 'Statistics';

  @override
  String get savedWordsStatistics => 'Saved Words Statistics';

  @override
  String get totalSaved => 'Total Saved';

  @override
  String get needReview => 'Need Review';

  @override
  String get reviewedToday => 'Reviewed Today';

  @override
  String get allWords => 'All Words';

  @override
  String get recent => 'Recent';

  @override
  String get history => 'History';

  @override
  String get noHistoryYet => 'No history yet';

  @override
  String get viewedWordsWillAppearHere =>
      'Your viewed and searched words\nwill appear here';

  @override
  String get errorLoadingHistory => 'Error loading history';

  @override
  String get clearHistory => 'Clear History';

  @override
  String get clearHistoryConfirmation =>
      'Are you sure you want to clear all history?';

  @override
  String get selectLevelToStart => 'Select a level to start';

  @override
  String get yourQuizIsReady => 'Your Quiz is Ready!';

  @override
  String get strokes => 'Strokes';

  @override
  String get strokesProgress => 'Strokes Progress';

  @override
  String get drawOnCanvasToPractice => 'Draw on the canvas to practice writing';

  @override
  String get scoreMyWriting => 'Score My Writing';

  @override
  String get analyzingYourHandwriting => 'Analyzing your handwriting...';

  @override
  String get canvasNotReady => 'Canvas not ready';

  @override
  String get scoringFailed => 'Scoring Failed';

  @override
  String get dismiss => 'Dismiss';

  @override
  String get radical => 'Radical';

  @override
  String get totalStrokes => 'Total strokes';

  @override
  String get swipeLeftRightToNavigate => 'Swipe left/right to navigate';

  @override
  String get strokeOrder => 'Stroke Order';

  @override
  String get scoringExcellent => 'Excellent';

  @override
  String get scoringVeryGood => 'Very Good';

  @override
  String get scoringGood => 'Good';

  @override
  String get scoringFair => 'Fair';

  @override
  String get scoringPoor => 'Poor';

  @override
  String get missingOneStroke => 'Missing 1 stroke';

  @override
  String get missingTwoStrokes => 'Missing 2 strokes';

  @override
  String missingNStrokes(int count) {
    return 'Missing $count strokes';
  }

  @override
  String get suggestedQuestions => 'Suggested Questions';

  @override
  String get quickResponse => 'Quick Response';

  @override
  String get detailedGrammarExplanation => 'Detailed Grammar Explanation';

  @override
  String get pronunciationSupport => 'Standard Pronunciation Support';

  @override
  String get vocabularyHskLevels => 'Vocabulary HSK Levels';

  @override
  String levelsCount(int count) {
    return '$count levels';
  }

  @override
  String wordsCount(int count) {
    return '$count words';
  }

  @override
  String get byLevel => 'By Level';

  @override
  String lessonsCount(int count) {
    return '$count lessons';
  }

  @override
  String get levelAssessmentTest => 'Level Assessment Test';

  @override
  String get tocfl => 'TOCFL';

  @override
  String get suggestedQuestion => 'Suggested questions';

  @override
  String get loadingExamDetails => 'Loading exam details...';

  @override
  String get startTheTestAgain => 'Start the test again';

  @override
  String get preparingExam => 'Preparing exam';

  @override
  String get canRetry => 'Can retry';

  @override
  String get singleAttempt => 'Single attempt';

  @override
  String get testContent => 'Test content';

  @override
  String get numberOfTests => 'Number of tests';

  @override
  String get downloadFail => 'Download failed';

  @override
  String get chooseTheCorrectWord => 'Choose the correct word';

  @override
  String get fillInTheGapWithCorrectWord =>
      'Fill in the gap with the correct word:';

  @override
  String get selectPart => 'Select Part';

  @override
  String get listeningSection => 'Listening';

  @override
  String get readingSection => 'Reading';

  @override
  String part(int number) {
    return 'Part $number';
  }

  @override
  String get trueOrFalse => 'True or False';

  @override
  String get matchSentencesWithPictures => 'Match sentences with pictures';

  @override
  String get matchDialoguesWithPictures => 'Match dialogues with pictures';

  @override
  String get matchWithPictures => 'Match with pictures';

  @override
  String get chooseTheRightAnswer => 'Choose the right answer';

  @override
  String get fillInTheGapPart => 'Fill in the gap';

  @override
  String get chooseTheRightPictures => 'Choose the right pictures';

  @override
  String get chooseTheRightSentences => 'Choose the right sentences';

  @override
  String get unknownQuizType => 'Unknown quiz type';

  @override
  String typeAdapter(String value) {
    return 'Type adapter: $value';
  }

  @override
  String get noMoreQuestions => 'No more questions';

  @override
  String get noPictureOptionsAvailable => 'No picture options available';

  @override
  String get noSentenceOptionsAvailable => 'No sentence options available';

  @override
  String get finishExam => 'Finish Exam';

  @override
  String get nextSection => 'Next Section';

  @override
  String get noGoBack => 'No, go back';

  @override
  String get pronounce => 'Pronounce';

  @override
  String get practiceMakesPerfect => 'Practice makes perfect';

  @override
  String get scorePronunciation => 'Score pronunciation';

  @override
  String get analyzeAccuracyFluency => 'Analyze accuracy and fluency with AI';

  @override
  String get watchPeoplePronounce => 'Watch people pronounce';

  @override
  String get failedToInitialize => 'Failed to initialize pronunciation engine';

  @override
  String get noWordsAvailable => 'No words available';

  @override
  String xminutes(int value) {
    return '$value minutes';
  }

  @override
  String questionNumber(Object number) {
    return 'Question $number';
  }

  @override
  String get finishQuiz => 'Finish Quiz';

  @override
  String get chooseTheCorrectAnswer => 'Choose the correct answer';

  @override
  String theCorrectAnswerIs(Object answer) {
    return 'The correct answer is $answer.';
  }

  @override
  String theCorrectAnswerIsPicture(Object number) {
    return 'The correct answer is picture $number.';
  }

  @override
  String theCorrectAnswerIsOption(Object number) {
    return 'The correct answer is option $number.';
  }

  @override
  String get trueAnswer => 'True';

  @override
  String get falseAnswer => 'False';

  @override
  String get attempts => 'Attempts';

  @override
  String get chooseTheCorrectSentence => 'Choose the correct sentence:';

  @override
  String get fillInTheGap => 'Fill in the gap with the correct word:';

  @override
  String get mockExamTitle => 'Mock Exam';

  @override
  String get realMockExamTitle => 'Real Mock Exam';

  @override
  String get loginRequired => 'Login Required';

  @override
  String get loginRequiredForExam => 'You need to login to access this exam';

  @override
  String loginRequiredForExamNumber(String examNumber) {
    return 'You need to login to take exam #$examNumber';
  }

  @override
  String get goBackButton => 'Go Back';

  @override
  String get examCompleted => 'Exam Completed';

  @override
  String get switchPart => 'Switch Part?';

  @override
  String get switchPartMessage =>
      'Your progress in the current part will be saved. Do you want to switch to another part?';

  @override
  String get switchE => 'Switch';

  @override
  String get current => 'Current';

  @override
  String get testListeningComprehension =>
      'Test your listening comprehension skills';

  @override
  String get testReadingComprehension =>
      'Test your reading comprehension skills';

  @override
  String startSection(String section) {
    return 'Start $section';
  }

  @override
  String incorrectTheCorrectAnswerIs(String answer) {
    return 'Incorrect! The correct answer is $answer';
  }

  @override
  String get questionLabel => 'Question';

  @override
  String get noSectionsAvailable => 'No sections available in this exam';

  @override
  String invalidSectionIndex(int current, int total) {
    return 'Invalid section index: $current / $total';
  }

  @override
  String noQuestionsInSection(String section) {
    return 'No questions available in section: $section';
  }

  @override
  String get noSectionAvailable => 'No section available';

  @override
  String get checkBackLaterForNewContent => 'Check back later for new content';

  @override
  String get selectTrueOrFalse => 'Select true or false';

  @override
  String get chooseTheCorrectImage => 'Choose the correct image';

  @override
  String get selectCorrectSentence => 'Select the correct sentence';

  @override
  String get completeTheBlank => 'Complete the blank';

  @override
  String get matchPairCorrectly => 'Match pair correctly';

  @override
  String get chooseOneAnswer => 'Choose one answer';

  @override
  String get readingExercise => 'Reading Exercise';

  @override
  String sets(int count) {
    return '$count sets';
  }

  @override
  String totalTimeI(int minutes) {
    return 'Time: $minutes mins';
  }

  @override
  String get note => 'Note';

  @override
  String get noteDeleted => 'Note deleted';

  @override
  String get noteSaved => 'Note saved';

  @override
  String get synonym => 'Synonym';

  @override
  String get antonym => 'Antonym';

  @override
  String get image => 'Image';

  @override
  String get changeImage => 'Change image';

  @override
  String get setsLabel => 'Sets:';

  @override
  String get downloadDictionary => 'Download Dictionary';

  @override
  String get dictionaryNotDownloadedTitle => 'Dictionary Not Downloaded';

  @override
  String get dictionaryNotDownloadedMessage =>
      'Download the dictionary to view word details, examples and grammar';
}
