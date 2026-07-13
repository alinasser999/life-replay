class AppLocalizations {
  final String localeName;

  const AppLocalizations._(this.localeName);

  static const AppLocalizations english = AppLocalizations._('en');
  static const AppLocalizations arabic = AppLocalizations._('ar');

  bool get isRTL => localeName == 'ar';

  static AppLocalizations of(dynamic context) {
    return context is AppLocalizations ? context : english;
  }

}

class AppStrings {
  AppStrings._();

  static String of(String key, String locale) {
    return _all[key]?[locale] ?? _all[key]?['en'] ?? key;
  }

  static const _all = <String, Map<String, String>>{
    'app_name': {'en': 'Life Replay', 'ar': 'لايف ريبلاي'},
    'tagline': {'en': 'Your life. Replayed.', 'ar': 'حياتك. تُعاد.'},
    'auth_subtitle': {'en': 'Rediscover the moments that made you who you are.', 'ar': 'أعد اكتشاف اللحظات التي جعلتك من أنت.'},
    'continue_apple': {'en': 'Continue with Apple', 'ar': 'المتابعة مع Apple'},
    'continue_google': {'en': 'Continue with Google', 'ar': 'المتابعة مع Google'},
    'continue_guest': {'en': 'Continue as Guest', 'ar': 'المتابعة كضيف'},
    'sign_in_email': {'en': 'Sign in with email instead', 'ar': 'تسجيل الدخول بالبريد الإلكتروني'},
    'back_to_social': {'en': 'Back to social sign in', 'ar': 'العودة لتسجيل الدخول الاجتماعي'},
    'email': {'en': 'Email', 'ar': 'البريد الإلكتروني'},
    'password': {'en': 'Password', 'ar': 'كلمة المرور'},
    'sign_in': {'en': 'Sign In', 'ar': 'تسجيل الدخول'},
    'create_account_btn': {'en': 'Create Account', 'ar': 'إنشاء حساب'},
    'enter_email_password': {'en': 'Enter email and password.', 'ar': 'أدخل البريد الإلكتروني وكلمة المرور.'},
    'password_min': {'en': 'Password must be at least 6 characters.', 'ar': 'كلمة المرور يجب أن تكون 6 أحرف على الأقل.'},
    'account_created': {'en': 'Account created! Check your email to confirm.', 'ar': 'تم إنشاء الحساب! تحقق من بريدك الإلكتروني للتأكيد.'},
    'privacy_footer': {'en': 'Your data. Your rules. Privacy built in.', 'ar': 'بياناتك. قواعدك. الخصوصية مضمونة.'},
    'todays_memory': {'en': "Today's Memory", 'ar': 'ذكريات اليوم'},
    'recent_memories': {'en': 'Recent Memories', 'ar': 'أحدث الذكريات'},
    'see_all': {'en': 'See all', 'ar': 'عرض الكل'},
    'load_more': {'en': 'Load more', 'ar': 'تحميل المزيد'},
    'view_all_memories': {'en': 'View all memories', 'ar': 'عرض كل الذكريات'},
    'notifications_soon': {'en': 'Notifications coming soon', 'ar': 'الإشعارات قريباً'},
    'no_memories_yet': {'en': 'No memories yet', 'ar': 'لا توجد ذكريات بعد'},
    'import_photos': {'en': 'Import Photos', 'ar': 'استيراد الصور'},
    'start_building': {'en': 'Start building your timeline', 'ar': 'ابدأ ببناء خطك الزمني'},
    'memory_imported': {'en': 'Memory imported!', 'ar': 'تم استيراد الذكرى!'},
    'could_not_import': {'en': 'Could not import image.', 'ar': 'تعذر استيراد الصورة.'},
    'search_hint': {'en': 'Search memories, people, places...', 'ar': 'ابحث في الذكريات، الأشخاص، الأماكن...'},
    'results': {'en': 'Results', 'ar': 'النتائج'},
    'no_results': {'en': 'No results found', 'ar': 'لم يتم العثور على نتائج'},
    'try_different_search': {'en': 'Try a different search or filter.', 'ar': 'جرب بحثاً أو فلتراً مختلفاً.'},
    'no_memories_explore': {'en': 'No memories to explore yet', 'ar': 'لا توجد ذكريات للاستكشاف بعد'},
    'people': {'en': 'People', 'ar': 'الأشخاص'},
    'all_people_coming_soon': {'en': 'All people coming soon', 'ar': 'كل الأشخاص قريباً'},
    'no_people_detected': {'en': 'No people detected yet', 'ar': 'لم يتم التعرف على أشخاص بعد'},
    'replay': {'en': 'Replay', 'ar': 'إعادة العرض'},
    'featured_replays': {'en': 'Featured Replays', 'ar': 'أبرز إعادة العرض'},
    'no_replays_yet': {'en': 'No replays yet', 'ar': 'لا توجد إعادة عرض بعد'},
    'no_replays_subtitle': {'en': 'Add more memories to unlock your first replay.', 'ar': 'أضف المزيد من الذكريات لفتح أول إعادة عرض.'},
    'settings': {'en': 'Settings', 'ar': 'الإعدادات'},
    'theater_mode': {'en': 'Theater Mode', 'ar': 'وضع المسرح'},
    'theater_mode_on': {'en': 'Theater Mode On', 'ar': 'وضع المسرح مفعل'},
    'backup_sync': {'en': 'Backup & Sync', 'ar': 'النسخ الاحتياطي والمزامنة'},
    'privacy': {'en': 'Privacy', 'ar': 'الخصوصية'},
    'notifications': {'en': 'Notifications', 'ar': 'الإشعارات'},
    'about': {'en': 'About', 'ar': 'حول'},
    'sign_out': {'en': 'Sign Out', 'ar': 'تسجيل الخروج'},
    'signed_out': {'en': 'Signed out successfully', 'ar': 'تم تسجيل الخروج بنجاح'},
    'could_not_sign_out': {'en': 'Could not sign out. Please try again.', 'ar': 'تعذر تسجيل الخروج. حاول مرة أخرى.'},
    'backup_sync_soon': {'en': 'Backup & Sync coming soon', 'ar': 'النسخ الاحتياطي والمزامنة قريباً'},
    'privacy_soon': {'en': 'Privacy settings coming soon', 'ar': 'إعدادات الخصوصية قريباً'},
    'notifications_soon_settings': {'en': 'Notification settings coming soon', 'ar': 'إعدادات الإشعارات قريباً'},
    'about_version': {'en': 'Life Replay v1.0.0', 'ar': 'لايف ريبلاي الإصدار ١.٠.٠'},
    'similar_memories': {'en': 'Similar Memories', 'ar': 'ذكريات مشابهة'},
    'memories': {'en': 'Memories', 'ar': 'الذكريات'},
    'albums': {'en': 'Albums', 'ar': 'الألبومات'},
    'replays_nav': {'en': 'Replays', 'ar': 'إعادة العرض'},
    'welcome_title': {'en': 'Welcome to Life Replay', 'ar': 'مرحباً بك في لايف ريبلاي'},
    'language': {'en': 'Language', 'ar': 'اللغة'},
    'english_label': {'en': 'English', 'ar': 'English'},
    'arabic_label': {'en': 'العربية', 'ar': 'العربية'},
    'check_connection': {'en': 'Could not load your memories. Check your connection.', 'ar': 'تعذر تحميل ذكرياتك. تحقق من اتصالك.'},
    'could_not_refresh': {'en': 'Could not refresh.', 'ar': 'تعذر التحديث.'},
    'search_failed': {'en': 'Search failed. Please try again.', 'ar': 'فشل البحث. حاول مرة أخرى.'},
    'could_not_save': {'en': 'Could not save memory.', 'ar': 'تعذر حفظ الذكرى.'},
    'member_since': {'en': 'Member since', 'ar': 'عضو منذ'},
    'your_name': {'en': 'Your Name', 'ar': 'اسمك'},
    'no_people_profile': {'en': 'No people detected yet', 'ar': 'لم يتم التعرف على أشخاص بعد'},
  };
}
