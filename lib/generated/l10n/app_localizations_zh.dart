// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get myName => '我的姓名';

  @override
  String get hello => '你好！ 👋';

  @override
  String get whatToLearnToday => '今天想学什么？';

  @override
  String get continueLearning => '继续学习！ 🚀';

  @override
  String get dailyProgressMessage => '你今天已完成 3/5 课';

  @override
  String get continueButton => '继续';

  @override
  String get quickActions => '快捷操作';

  @override
  String get vocabularyCount => '120 词汇';

  @override
  String get pronunciation => '发音';

  @override
  String get pronunciationCount => '8 课';

  @override
  String get weeklyProgress => '每周进度';

  @override
  String get weeklyProgressCount => '5/7 天';

  @override
  String get learningTime => '学习时间：2h 30p';

  @override
  String get goal => '目标：3h 30p';

  @override
  String get recentLessons => '最近课程';

  @override
  String get seeAll => '查看全部';

  @override
  String get unit1Greetings => '第一单元：问候';

  @override
  String get unit2Family => '第二单元：家庭';

  @override
  String get home => '首页';

  @override
  String get learning => '学习';

  @override
  String get practice => '练习';

  @override
  String get game => '游戏';

  @override
  String get learningPage => '学习';

  @override
  String get practicePage => '练习';

  @override
  String get gamePage => '游戏';

  @override
  String get profilePage => '个人资料';

  @override
  String get inDevelopment => '开发中...';

  @override
  String get englishLearning => '英语学习';

  @override
  String get easyEnglishLearning => '轻松学英语';

  @override
  String get unlockPrevious => '完成前面的模块以解锁';

  @override
  String get listening => '听力';

  @override
  String get speaking => '口语';

  @override
  String get reading => '阅读';

  @override
  String get writing => '写作';

  @override
  String get overallProgress => '总进度';

  @override
  String get totalLessons => '课程';

  @override
  String get timeSpent => '时间';

  @override
  String get currentStreak => '连续天数';

  @override
  String get streak => '连续天数';

  @override
  String get skillModules => '技能模块';

  @override
  String get selectSkill => '选择一项技能来练习并提高英语';

  @override
  String get locked => '已锁定';

  @override
  String get completedLessons => '已完成';

  @override
  String get listeningDesc => '通过音频内容提高理解能力';

  @override
  String get speakingDesc => '练习发音和对话';

  @override
  String get readingDesc => '增强阅读理解能力';

  @override
  String get writingDesc => '培养写作和语法能力';

  @override
  String get vocabulary => '词汇';

  @override
  String get searchVocabulary => '搜索词汇...';

  @override
  String get all => '全部';

  @override
  String get favorites => '收藏';

  @override
  String get retry => '重试';

  @override
  String get tryAgain => '再试一次';

  @override
  String get keyFeatures => '核心功能';

  @override
  String get startLearning => '开始学习';

  @override
  String get continueee => '继续';

  @override
  String get register => '注册';

  @override
  String get dontHaveAccount => '还没有账号？ ';

  @override
  String get alreadyHaveAccount => '已经有账号了？ ';

  @override
  String get forgetPassword => '忘记密码';

  @override
  String get resetPassword => '重置密码';

  @override
  String get rememberMe => '记住我';

  @override
  String get noAccountYet => '还没有账号？ ';

  @override
  String get registerNow => '立即注册';

  @override
  String get email => '电子邮件';

  @override
  String get password => '密码';

  @override
  String get confirmPassword => '确认密码';

  @override
  String get fullName => '全名';

  @override
  String get emailPlaceholder => 'example@gmail.com';

  @override
  String get passwordPlaceholder => '••••••••';

  @override
  String get namePlaceholder => '张三';

  @override
  String get loginTitle => '登录';

  @override
  String get registerTitle => '创建账号';

  @override
  String get startJourney => '开启你的中文学习之旅';

  @override
  String get agreeWith => '我同意 ';

  @override
  String get termsOfService => '服务条款';

  @override
  String get and => ' 和 ';

  @override
  String get privacyPolicy => '隐私政策';

  @override
  String get alreadyHaveAccountQ => '已经有账号了？ ';

  @override
  String get loginNow => '登录';

  @override
  String loginSuccess(String userName) {
    return '登录成功！欢迎 $userName';
  }

  @override
  String registerSuccess(String userName) {
    return '注册成功！欢迎 $userName';
  }

  @override
  String get pleaseFillEmail => '请输入您的电子邮件';

  @override
  String get invalidEmail => '电子邮件格式无效';

  @override
  String get pleaseFillPassword => '请输入您的密码';

  @override
  String get passwordTooShort => '密码长度至少为 6 位';

  @override
  String get pleaseFillName => '请输入您的姓名';

  @override
  String get nameTooShort => '姓名长度至少为 2 位';

  @override
  String get pleaseFillConfirmPassword => '请确认您的密码';

  @override
  String get passwordMismatch => '密码不匹配';

  @override
  String get incorrectCredentials => '电子邮件或密码错误';

  @override
  String get emailAlreadyExists => '该电子邮件已被注册';

  @override
  String get pleaseAcceptTerms => '请接受服务条款';

  @override
  String errorOccurred(String error) {
    return '发生错误：$error';
  }

  @override
  String get loginWithGoogle => 'Google';

  @override
  String get loginWithFacebook => 'Facebook';

  @override
  String get orLoginWith => '或使用以下方式登录';

  @override
  String get orRegisterWith => '或使用以下方式注册';

  @override
  String googleLoginFailed(String error) {
    return 'Google 登录失败：$error';
  }

  @override
  String facebookLoginFailed(String error) {
    return 'Facebook 登录失败：$error';
  }

  @override
  String googleRegisterFailed(String error) {
    return 'Google 注册失败：$error';
  }

  @override
  String facebookRegisterFailed(String error) {
    return 'Facebook 注册失败：$error';
  }

  @override
  String get learnChineseEasily => '轻松学中文';

  @override
  String get studyChinese => '学习中文';

  @override
  String get passwordNotMatch => '密码不匹配';

  @override
  String get logout => '登出';

  @override
  String get logoutConfirm => '您确定要登出吗？';

  @override
  String get logoutSuccess => '登出成功';

  @override
  String get editProfile => '编辑资料';

  @override
  String get updatePersonalInfo => '更新个人信息';

  @override
  String get language => '语言';

  @override
  String get vietnamese => '越南语';

  @override
  String get notifications => '通知';

  @override
  String get manageNotifications => '管理您的通知';

  @override
  String get security => '安全';

  @override
  String get changePasswordAndSecurity => '更改密码、账号安全';

  @override
  String get helpAndSupport => '帮助与支持';

  @override
  String get faqAndContact => '常见问题、联系我们';

  @override
  String get aboutApp => '关于应用';

  @override
  String get version => '版本 1.0.0';

  @override
  String memberSince(String date) {
    return '注册日期：$date';
  }

  @override
  String get wordsLearned => '已学单词';

  @override
  String get streakDays => '连续天数';

  @override
  String get points => '积分';

  @override
  String get cannotLoadUser => '无法加载用户信息';

  @override
  String get cannotOpenLink => '无法打开链接';

  @override
  String get myLists => '我的列表';

  @override
  String get dailyWords => '每日单词';

  @override
  String get learningCategories => '学习类别';

  @override
  String get welcomeToLanGeek => '欢迎来到 LanGeek！';

  @override
  String get startYourLearningJourney => '开始你的学习之旅';

  @override
  String get myList => '我的列表';

  @override
  String savedWords(int count) {
    return '$count 个单词';
  }

  @override
  String get dailyVocabulary => '每日词汇';

  @override
  String newWords(int count) {
    return '$count 个新单词';
  }

  @override
  String get recommended => '推荐';

  @override
  String get startLearnChinese => '立即开始\n学习中文';

  @override
  String get start => '开始';

  @override
  String get basedOnLevel => '按等级';

  @override
  String get levelTest => '水平测试';

  @override
  String get mostPopular => '最受欢迎';

  @override
  String get topicBased => '按话题';

  @override
  String get textbooks => '教科书';

  @override
  String get categorizedList => '分类列表';

  @override
  String lessons(int count) {
    return '$count 课';
  }

  @override
  String get changeLanguage => '更改语言';

  @override
  String get languageChanged => '语言更改成功';

  @override
  String get english => '英语';

  @override
  String get listOfRadicals => '部首表';

  @override
  String get sortBy => '排序方式';

  @override
  String get allCharacters => '全部';

  @override
  String get learned => '已学';

  @override
  String get notLearned => '未学';

  @override
  String get favorite => '收藏';

  @override
  String get defaultOrder => '默认顺序';

  @override
  String get strokeCount => '按笔画数';

  @override
  String get alphabetical => '按字母顺序';

  @override
  String get searchCharacterPlaceholder => '搜索汉字、拼音、含义...';

  @override
  String get selectHskLevel => '选择 HSK 等级';

  @override
  String get hskLevel1 => 'HSK 1级';

  @override
  String get hskLevel2 => 'HSK 2级';

  @override
  String get hskLevel3 => 'HSK 3级';

  @override
  String get hskLevel4 => 'HSK 4级';

  @override
  String get hskLevel5 => 'HSK 5级';

  @override
  String get hskLevel6 => 'HSK 6级';

  @override
  String get levelDescription1 => '入门 - 150 词';

  @override
  String get levelDescription2 => '初级 - 300 词';

  @override
  String get levelDescription3 => '中级下 - 600 词';

  @override
  String get levelDescription4 => '中级 - 1200 词';

  @override
  String get levelDescription5 => '中级上 - 2500 词';

  @override
  String get levelDescription6 => '高级 - 5000+ 词';

  @override
  String get noCharactersFound => '未找到相关汉字';

  @override
  String get errorLoadingCharacters => '加载汉字时出错';

  @override
  String strokesCount(int count) {
    return '$count 画';
  }

  @override
  String changeLanguagePrompt(String language) {
    return '将语言更改为 $language？';
  }

  @override
  String get appName => 'NihaoBuddy';

  @override
  String greetingUser(String userName) {
    return '嗨，$userName！让我们开始学习吧！';
  }

  @override
  String get dailyLesson => '每日课程';

  @override
  String unlockLesson(String lessonName) {
    return '解锁 “$lessonName”';
  }

  @override
  String get unit1Greeting => '第一单元：问候！';

  @override
  String get startLesson => '开始课程';

  @override
  String get practiceZone => '练习区';

  @override
  String get characters => '汉字';

  @override
  String get quiz => '测验';

  @override
  String get exam => '考试';

  @override
  String get viewAll => '查看全部';

  @override
  String get mockExam => '模拟考';

  @override
  String get practiceExamEnvironment => '练习考试环境';

  @override
  String get realMockExam => '实战模拟考';

  @override
  String get simulatedRealExamEnvironment => '模拟真实考试环境...';

  @override
  String get newChineseExams => '新中文考试';

  @override
  String get latestExamFormat => '最新考试格式...';

  @override
  String get progressOverview => '进度概览';

  @override
  String skillsFluent(int percent) {
    return '技能：$percent% 熟练';
  }

  @override
  String streakDaysCount(int days) {
    return '连续：$days 天';
  }

  @override
  String get friendsActivity => '好友动态';

  @override
  String friendCompletedLesson(String friendName, String lessonName) {
    return '$friendName 完成了 “$lessonName”！';
  }

  @override
  String get grammar => '语法';

  @override
  String get grammarSubtitle => '语法';

  @override
  String get vocabularySubtitle => '词汇';

  @override
  String get pronunciationSubtitle => '发音';

  @override
  String get expressions => '表达';

  @override
  String get expressionsSubtitle => '短语';

  @override
  String get readingSubtitle => '阅读';

  @override
  String get startQuiz => '开始测验';

  @override
  String get questions => '题目';

  @override
  String minutes(int count) {
    return '$count 分钟';
  }

  @override
  String get question => '问题';

  @override
  String get ofPreposition => '之';

  @override
  String get skip => '跳过';

  @override
  String get continueText => '继续';

  @override
  String get exit => '退出';

  @override
  String get cancel => '取消';

  @override
  String get exitConfirmation => '您确定要退出测验吗？您的进度将会丢失。';

  @override
  String get yourScore => '您的得分';

  @override
  String get correct => '正确';

  @override
  String get incorrect => '错误';

  @override
  String get skipped => '已跳过';

  @override
  String get total => '总计';

  @override
  String get backToHome => '返回首页';

  @override
  String get reviewAnswers => '查看答案';

  @override
  String get quizHub => '测验中心';

  @override
  String get challengeYourself => '挑战自我！';

  @override
  String get testYourKnowledge => '通过各种测验测试您的知识';

  @override
  String get yourProgress => '您的进度';

  @override
  String get radicalQuiz => '部首测验';

  @override
  String get radicalQuizDesc => '测试汉字部首';

  @override
  String get hskExams => 'HSK考试';

  @override
  String get hskExamsDesc => '按等级练习HSK';

  @override
  String get readingTests => '阅读测试';

  @override
  String get readingTestsDesc => '练习汉语阅读理解';

  @override
  String get listeningTests => '听力测试';

  @override
  String get listeningTestsDesc => '练习汉语听力';

  @override
  String get mockExams => '模拟考试';

  @override
  String get mockExamsDesc => 'HSK模拟测试';

  @override
  String get realMockExams => '真题考试';

  @override
  String get realMockExamsDesc => 'HSK真题测试';

  @override
  String get exams => '考试';

  @override
  String get vocabularyQuiz => '词汇测验';

  @override
  String get vocabularyQuizDesc => '测试您的词汇量';

  @override
  String get grammarQuiz => '语法测验';

  @override
  String get grammarQuizDesc => '测试语法规则';

  @override
  String get listeningQuiz => '听力测验';

  @override
  String get listeningQuizDesc => '测试听力技能';

  @override
  String get comingSoon => '即将推出';

  @override
  String get comingSoonMessage => '此功能即将推出';

  @override
  String get ok => '确定';

  @override
  String get completed => '已完成';

  @override
  String get bestScore => '最高分';

  @override
  String get totalTime => '总用时';

  @override
  String get vocabularyLearning => '词汇学习';

  @override
  String get searchResults => '个搜索结果';

  @override
  String get noVocabularyFound => '未找到相关词汇';

  @override
  String get tryDifferentSearch => '尝试不同的搜索词或等级';

  @override
  String get tapToChangeLevel => '点击更改等级';

  @override
  String get level => '等级';

  @override
  String get topics => '话题';

  @override
  String get searchTopics => '搜索话题...';

  @override
  String get noTopicsFound => '未找到话题';

  @override
  String get clearSearch => '清除搜索';

  @override
  String get vocabularyLevelPageTitle => '按等级';

  @override
  String get noLevelsFound => '未找到等级';

  @override
  String get hsk1Description => '入门 - 150 个基础词汇';

  @override
  String get hsk2Description => '初级 - 300 个日常交流词汇';

  @override
  String get hsk3Description => '中级下 - 600 个常用词汇';

  @override
  String get hsk4Description => '中级 - 1200 个进阶词汇';

  @override
  String get hsk5Description => '中级上 - 2500 个专业词汇';

  @override
  String get hsk6Description => '高级 - 5000+ 个复杂词汇';

  @override
  String topicVocabulary(int topicId) {
    return '话题 $topicId 词汇';
  }

  @override
  String hskVocabulary(String level) {
    return 'HSK $level 词汇';
  }

  @override
  String get review => '复习';

  @override
  String get flashcard => '闪卡';

  @override
  String get spelling => '拼写';

  @override
  String get questionMode => '测验模式';

  @override
  String get partOfSpeech => '词性';

  @override
  String get traditional => '繁体';

  @override
  String get strokeCountLabel => '笔画';

  @override
  String get example => '例句';

  @override
  String noVocabularyForTopic(String topicName) {
    return '话题 $topicName 下没有词汇';
  }

  @override
  String get definition => '定义';

  @override
  String get chooseFlashcardMode => '选择闪卡模式';

  @override
  String get wordFirstMode => '单词优先模式';

  @override
  String get displayEnglishFirst => '先显示英文单词';

  @override
  String get meaningFirstMode => '含义优先模式';

  @override
  String get displayVietnameseFirst => '先显示中文含义';

  @override
  String get exitLesson => '退出学习？';

  @override
  String get exitLessonMessage => '您的学习进度将不会被保存。您确定要退出吗？';

  @override
  String get accuracy => '准确率';

  @override
  String get wrong => '错误';

  @override
  String get learnAgain => '再次学习';

  @override
  String get tapToViewDefinition => '点击查看定义';

  @override
  String get aiTutor => 'AI 导师';

  @override
  String get chatHistory => '聊天记录';

  @override
  String get clearConversation => '清除对话';

  @override
  String get clearConversationConfirm => '您确定要清除此对话吗？';

  @override
  String get clear => '清除';

  @override
  String get typeMessage => '输入消息...';

  @override
  String get welcomeToAiTutor => '欢迎使用 AI 导师';

  @override
  String get aiTutorDescription => '可以问我任何关于中文学习的问题！我可以帮你解决词汇、语法等难题。';

  @override
  String get noHistory => '暂无聊天记录';

  @override
  String get startChatting => '开始与 AI 导师聊天，记录将显示在这里';

  @override
  String get deleteChat => '删除聊天';

  @override
  String get deleteChatConfirm => '您确定要删除此聊天吗？';

  @override
  String get delete => '删除';

  @override
  String get clearAllHistory => '清除所有记录';

  @override
  String get clearAllHistoryConfirm => '您确定要清除所有聊天记录吗？此操作无法撤销。';

  @override
  String get clearAll => '清除全部';

  @override
  String get loading => '加载中...';

  @override
  String get multipleChoice => '多选题';

  @override
  String get options => '选项';

  @override
  String get selectCorrectMeaning => '选择正确的含义';

  @override
  String get confirm => '确认';

  @override
  String get seeResults => '查看结果';

  @override
  String get nextQuestion => '下一题';

  @override
  String get exitQuizConfirmation =>
      'Are you sure you want to exit? Your progress will be lost.';

  @override
  String get time => '时间';

  @override
  String get done => '完成';

  @override
  String get learnedWords => '已学单词';

  @override
  String get notLearnedYet => '尚未学习';

  @override
  String get progressSaved => '进度已保存';

  @override
  String get mondayShort => '周一';

  @override
  String get tuesdayShort => '周二';

  @override
  String get wednesdayShort => '周三';

  @override
  String get thursdayShort => '周四';

  @override
  String get fridayShort => '周五';

  @override
  String get saturdayShort => '周六';

  @override
  String get sundayShort => '周日';

  @override
  String get oneStepADay => '每天进步一点点';

  @override
  String onlineMinutes(int minutes) {
    return '在线 $minutes 分钟';
  }

  @override
  String get examDetails => '考试详情';

  @override
  String get examInformation => '考试信息';

  @override
  String get completeExamDetails => '完成所有部分以结束考试';

  @override
  String get totalQuestionsLabel => '题目总数';

  @override
  String get durationLabel => '考试时长';

  @override
  String minutesValue(Object count) {
    return '$count 分钟';
  }

  @override
  String get examSections => '考试部分';

  @override
  String questionsAndMinutes(Object minutes, Object questions) {
    return '$questions 题 • $minutes 分钟';
  }

  @override
  String get startExam => '开始考试';

  @override
  String get listeningSectionTitle => '听力部分';

  @override
  String get listeningSectionInstructions => '仔细听音频并回答问题';

  @override
  String get readingSectionTitle => '阅读部分';

  @override
  String get readingSectionInstructions => '仔细阅读并回答问题';

  @override
  String get exitExam => '退出考试';

  @override
  String get exitExamMessage => '您确定要退出吗？您的进度将会丢失。';

  @override
  String get timesUp => '时间到！';

  @override
  String get submitExam => '提交试卷';

  @override
  String get timeExpiredMessage => '考试时间已到。您的试卷将自动提交。';

  @override
  String answeredQuestionsCount(Object count, Object total) {
    return '您已回答 $total 题中的 $count 题';
  }

  @override
  String unansweredQuestionsWarning(Object count) {
    return '您还有 $count 题未回答。是否继续？';
  }

  @override
  String get confirmSubmitExam => '您确定要提交吗？';

  @override
  String get continueExamButton => '继续';

  @override
  String get viewResults => '查看结果';

  @override
  String get submit => '提交';

  @override
  String get errorLoadingExam => '加载考试出错';

  @override
  String get goBack => '返回';

  @override
  String get congratulations => '恭喜！';

  @override
  String get goodEffort => '表现不错！';

  @override
  String get youPassedExam => '你通过了考试！';

  @override
  String get keepPracticing => '继续练习，不断提高';

  @override
  String get score => '得分';

  @override
  String get totalTimeLabel => '总用时';

  @override
  String get swipeToContinue => '滑动以继续';

  @override
  String totalQuestions(Object count) {
    return '$count 题';
  }

  @override
  String duration(Object minutes) {
    return '$minutes 分钟';
  }

  @override
  String sectionsCount(Object count) {
    return '$count 部分';
  }

  @override
  String get hskExam => 'HSK 考试';

  @override
  String get examSubtitle => '选择一场考试开始';

  @override
  String get hskExamDescription => '官方 HSK 格式考试';

  @override
  String get errorLoadingExams => '加载考试列表出错';

  @override
  String get hsk1RealMockExam => 'HSK 1级 实战模拟考';

  @override
  String get hsk1MockExams => 'HSK 1级 模拟考';

  @override
  String get noExamsAvailable => '暂无可参加的考试';

  @override
  String get downloadingExamContent => '正在下载考试内容...';

  @override
  String get error => '错误';

  @override
  String get progressLabel => '进度';

  @override
  String get levelLabel => '等级';

  @override
  String get downloadAndStart => '下载并开始';

  @override
  String get continueExam => '继续考试';

  @override
  String get youAreAboutToStart => '您即将开始';

  @override
  String get profile => '个人资料';

  @override
  String get account => '账号';

  @override
  String get achievements => '成就';

  @override
  String get statistical => '统计';

  @override
  String get learningProgress => '学习进度';

  @override
  String get averageExamScore => '平均考试分数';

  @override
  String get memorize => '记忆';

  @override
  String get supportUs => '支持我们';

  @override
  String get other => '其他';

  @override
  String get shareApp => '分享应用给好友';

  @override
  String get suggestions => '应用改进建议';

  @override
  String get rateApp => '给我们评分（5星）';

  @override
  String get webVersion => 'Hanzii 网页版';

  @override
  String get devicesManager => '设备管理';

  @override
  String get signOut => '登出';

  @override
  String get signOutConfirmation => '您确定要登出吗？';

  @override
  String get noAchievements => '暂无成就';

  @override
  String get completedReview => '您已成功完成复习！';

  @override
  String get reviewMode => '复习模式';

  @override
  String get flashcardPractice => '闪卡练习';

  @override
  String get spellingPractice => '拼写练习';

  @override
  String get quizMode => '测验模式';

  @override
  String get completedReviewMode => '复习完成！';

  @override
  String get premiumUpgrade => '高级版';

  @override
  String get premiumMessage => '升级您的订阅以进行课程复习...';

  @override
  String get fillInBlankInstruction => '在空白处填入正确的单词。';

  @override
  String get next => '下一步 →';

  @override
  String get spellingTitle => '拼写';

  @override
  String get enterWord => '输入单词...';

  @override
  String get showHint => '显示提示';

  @override
  String get hideHint => '隐藏提示';

  @override
  String get hint => '提示';

  @override
  String get check => '检查';

  @override
  String get checking => '检查中...';

  @override
  String get viewResult => '查看结果';

  @override
  String get reviewResult => '复习结果';

  @override
  String get correctLabel => '正确';

  @override
  String get wrongLabel => '错误';

  @override
  String get yourAnswer => '您的答案：';

  @override
  String get correctAnswer => '正确答案：';

  @override
  String get youEntered => '您输入了：';

  @override
  String get empty => '(空)';

  @override
  String get fillInBlankType => '填空题';

  @override
  String get intermediate => '中级';

  @override
  String get quizResult => '测验结果';

  @override
  String get youSelected => '您选择了：';

  @override
  String get studyMethods => '学习方法';

  @override
  String get listeningExam => '听力';

  @override
  String get readingExam => '阅读';

  @override
  String get vocabTraining => '词汇训练';

  @override
  String get realMockExamType => '实战模拟考';

  @override
  String get mockExamsType => '模拟考';

  @override
  String get incorrectAnswers => '错误答案';

  @override
  String get onlineLessons => '在线课程';

  @override
  String comingSoonFeature(String feature) {
    return '$feature 功能正在开发中，敬请期待！';
  }

  @override
  String setsCount(int count) {
    return '$count 套';
  }

  @override
  String get availableLists => '可用列表';

  @override
  String get searchVocabularyPlaceholder => '搜索词汇...';

  @override
  String get masterYourWords => '掌握你的 HSK 和 TOCFL 词汇';

  @override
  String get filterBy => '筛选方式';

  @override
  String get allLevels => '所有等级';

  @override
  String get hskLevelsOnly => '仅 HSK 等级';

  @override
  String get tocflLevelsOnly => '仅 TOCFL 等级';

  @override
  String get exitQuiz => '退出测验？';

  @override
  String get progressWillBeLost => '进度将会丢失。';

  @override
  String get searchPlaceholder => '搜索';

  @override
  String get recentSearches => '最近搜索';

  @override
  String get clearButton => '清除';

  @override
  String get noResultsFound => '未找到结果';

  @override
  String get tryDifferentKeywords => '尝试不同的关键词';

  @override
  String get searchAcrossVocabulary => '搜索所有词汇';

  @override
  String get hskTocflAndMore => 'HSK、TOCFL 等';

  @override
  String get newBadge => '新';

  @override
  String get chooseWhatYouHear => '选出你听到的内容';

  @override
  String get whichWordMeans => '哪个单词的意思是：';

  @override
  String get continueQuiz => '继续测验';

  @override
  String get tryAgainButton => '再试一次';

  @override
  String get selectHSKLevel => '选择 HSK 等级';

  @override
  String get selectTOCFLLevel => '选择 TOCFL 等级';

  @override
  String get allTOCFLLevels => '所有 TOCFL 等级';

  @override
  String get words => '单词';

  @override
  String get autoPlay => '自动播放';

  @override
  String get stop => '停止';

  @override
  String get reviewQuiz => '回顾测验';

  @override
  String get unitReviewQuiz => '单元复习测验';

  @override
  String get quizCompleted => '测验完成！';

  @override
  String hskLevelLabel(int level) {
    return 'HSK $level 级';
  }

  @override
  String unitLabel(int number) {
    return '第 $number 单元';
  }

  @override
  String get pleaseLoginToAccessSavedWords => '请登录以查看收藏的单词';

  @override
  String get login => '登录';

  @override
  String get searchSavedWords => '搜索已收藏单词...';

  @override
  String get noWordsFound => '未找到单词';

  @override
  String get noSavedWordsYet => '暂无收藏单词';

  @override
  String get tryDifferentSearchTerm => '尝试不同的搜索词';

  @override
  String get startSavingWords => '开始在学习过程中收藏单词';

  @override
  String get authenticationRequired => '需要身份验证';

  @override
  String get oopsSomethingWentWrong => '糟糕！出错了';

  @override
  String get needLoginToAccessSavedWords => '您需要登录才能查看收藏的单词';

  @override
  String get goToLogin => '去登录';

  @override
  String get statistics => '统计数据';

  @override
  String get savedWordsStatistics => '已收藏单词统计';

  @override
  String get totalSaved => '总收藏数';

  @override
  String get needReview => '需要复习';

  @override
  String get reviewedToday => '今日已复习';

  @override
  String get allWords => '所有单词';

  @override
  String get recent => '最近';

  @override
  String get history => '历史记录';

  @override
  String get noHistoryYet => '暂无历史记录';

  @override
  String get viewedWordsWillAppearHere => '您查看或搜索过的单词\n将显示在这里';

  @override
  String get errorLoadingHistory => '加载历史记录出错';

  @override
  String get clearHistory => '清除历史记录';

  @override
  String get clearHistoryConfirmation => '您确定要清除所有历史记录吗？';

  @override
  String get selectLevelToStart => '选择一个等级开始';

  @override
  String get yourQuizIsReady => '测验已准备就绪！';

  @override
  String get strokes => '笔画';

  @override
  String get strokesProgress => '笔画进度';

  @override
  String get drawOnCanvasToPractice => '在画布上书写以练习';

  @override
  String get scoreMyWriting => '为我的书写打分';

  @override
  String get analyzingYourHandwriting => '正在分析您的手写内容...';

  @override
  String get canvasNotReady => '画布尚未就绪';

  @override
  String get scoringFailed => '打分失败';

  @override
  String get dismiss => '关闭';

  @override
  String get radical => '部首';

  @override
  String get totalStrokes => '总笔画';

  @override
  String get swipeLeftRightToNavigate => '左右滑动以切换';

  @override
  String get strokeOrder => '笔顺';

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
  String get suggestedQuestions => '推荐问题';

  @override
  String get quickResponse => '快速回答';

  @override
  String get detailedGrammarExplanation => '详细语法讲解';

  @override
  String get pronunciationSupport => '标准发音支持';

  @override
  String get vocabularyHskLevels => '词汇 HSK 等级';

  @override
  String levelsCount(int count) {
    return '$count 个等级';
  }

  @override
  String wordsCount(int count) {
    return '$count 个单词';
  }

  @override
  String get byLevel => '按等级';

  @override
  String lessonsCount(int count) {
    return '$count 课';
  }

  @override
  String get levelAssessmentTest => '水平评估测试';

  @override
  String get tocfl => 'TOCFL';

  @override
  String get suggestedQuestion => '推荐问题';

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
