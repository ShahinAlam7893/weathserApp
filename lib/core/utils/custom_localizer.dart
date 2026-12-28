class CustomLocalizer {
  static const Map<String, List<String>> _digits = {
    'en': [],
    'bn': []
  };

  static const Map<String, List<String>> _texts = {
    'en': [
      'Hourly Update',
      'Weekly Update'
    ],
    'bn': [
      'ঘণ্টাভিত্তিক আপডেট',
      'সাপ্তাহিক আপডেট'
    ]
  };

  static String _convertText(String input, String langCode){
    final targetText = _texts[langCode];
    final enText = _texts['en']!;

    if(targetText == null || enText == 'en') return input;
    String output = input;

    for(int i = 0; i< _texts.length; i++){
      output = output.replaceAll(enText[i], targetText[i]);
    }

    return output;
  }


  static String localizer(dynamic data, {required String langCode}){
    if(data == null) return '';

    if(data is num){
      return _convertDigits(data.toString(), langCode);
    }else if(data is String){
      return _convertText(data, langCode);
    }

    return data.toString();
  }
  static String _convertDigits(String input, String langCode){
    final targetDigits = _digits[langCode];
    final enDigits = _digits['en']!;

    if(targetDigits == null || enDigits == 'en') return input;

    String output = input;

    for(int i =0; i< _digits.length; i++){
      output = output.replaceAll(enDigits[i], targetDigits[i]);
    }
    return output;
  }
}