// services/weather_translator.dart
class WeatherTranslator {
  static const Map<String, String> _cond = {
    'sunny': 'مشمس',
    'clear': 'صافي',
    'partly cloudy': 'غائم جزئياً',
    'cloudy': 'غائم',
    'overcast': 'غائم',
    'mist': 'ضباب',
    'fog': 'ضباب',
    'patchy rain possible': 'قد يهطل بعض المطر',
    'light rain': 'ممطر خفيف',
    'moderate rain': 'ممطر',
    'heavy rain': 'ممطر غزير',
    'snow': 'ثلج',
    'thunderstorm': 'عاصفة رعدية',
    // أضف تعاريف أخرى حسب الـ API
  };

  static String translateCondition(String cond) {
    final key = cond.toLowerCase();
    // حاول إعادة قيمة مترجمة أو النص الأصلي لو غير موجود
    return _cond.entries
            .firstWhere(
              (e) => key.contains(e.key),
              orElse: () => MapEntry('', cond),
            )
            .value
            .isEmpty
        ? cond
        : _cond.entries.firstWhere((e) => key.contains(e.key)).value;
  }

  // لو حابب تعرض المدينة بالعربي (بعض الأسماء نترجمها)
  static String translateCity(String city) {
    // إذا عايز خريطة للمدن العربية أضيفها هنا، الآن نرجع الاسم كما هو
    return city;
  }

  // نصيحة بسيطة حسب الحالة
  static String getAdvice(String condition) {
    condition = condition.toLowerCase();

    if (condition.contains("sun") || condition.contains("clear")) {
      return "احرص على شرب المياه وارتداء نظارة شمس.";
    }
    if (condition.contains("rain")) {
      return "احمل معك شمسية قبل ما تنزل.";
    }
    if (condition.contains("cloud") || condition.contains("overcast")) {
      return "الجو مائل للبرودة، يفضل ارتداء جاكيت خفيف.";
    }
    if (condition.contains("mist") || condition.contains("fog")) {
      return "الطريق قد يكون زلقًا، القيادة بحذر مطلوبة.";
    }

    return "يوم جميل، أتمنى لك وقتًا سعيدًا!";
  }
}
