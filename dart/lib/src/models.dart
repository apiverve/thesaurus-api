/// Response models for the Thesaurus API.

/// API Response wrapper.
class ThesaurusResponse {
  final String status;
  final dynamic error;
  final ThesaurusData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  ThesaurusResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory ThesaurusResponse.fromJson(Map<String, dynamic> json) => ThesaurusResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? ThesaurusData.fromJson(json['data']) : null,
    premium: json['premium'] != null ? PremiumInfo.fromJson(json['premium']) : null,
  );

  Map<String, dynamic> toJson() => {
    'status': status,
    if (error != null) 'error': error,
    if (data != null) 'data': data,
    if (premium != null) 'premium': premium!.toJson(),
  };
}

/// Describes fields the current plan does not unlock. Locked fields arrive as null
/// in [data], and [lockedFields] names them (nested ones use dot paths).
class PremiumInfo {
  final String? message;
  final String? upgradeUrl;
  final List<String>? lockedFields;

  PremiumInfo({this.message, this.upgradeUrl, this.lockedFields});

  factory PremiumInfo.fromJson(Map<String, dynamic> json) => PremiumInfo(
    message: json['message'] as String?,
    upgradeUrl: json['upgrade_url'] as String?,
    lockedFields: (json['locked_fields'] as List?)?.map((e) => e.toString()).toList(),
  );

  Map<String, dynamic> toJson() => {
    if (message != null) 'message': message,
    if (upgradeUrl != null) 'upgrade_url': upgradeUrl,
    if (lockedFields != null) 'locked_fields': lockedFields,
  };
}

/// Response data for the Thesaurus API.

class ThesaurusData {
  String? word;
  num? similarCount;
  List<String>? similarWords;
  dynamic lemma;
  List<ThesaurusDataSensesItem>? senses;

  ThesaurusData({
    this.word,
    this.similarCount,
    this.similarWords,
    this.lemma,
    this.senses,
  });

  factory ThesaurusData.fromJson(Map<String, dynamic> json) => ThesaurusData(
      word: json['word'],
      similarCount: json['similarCount'],
      similarWords: (json['similarWords'] as List?)?.cast<String>(),
      lemma: json['lemma'],
      senses: (json['senses'] as List?)?.map((e) => ThesaurusDataSensesItem.fromJson(e)).toList(),
    );
}

class ThesaurusDataSensesItem {
  String? word;
  String? partOfSpeech;
  String? definition;
  List<String>? synonyms;

  ThesaurusDataSensesItem({
    this.word,
    this.partOfSpeech,
    this.definition,
    this.synonyms,
  });

  factory ThesaurusDataSensesItem.fromJson(Map<String, dynamic> json) => ThesaurusDataSensesItem(
      word: json['word'],
      partOfSpeech: json['partOfSpeech'],
      definition: json['definition'],
      synonyms: (json['synonyms'] as List?)?.cast<String>(),
    );
}

class ThesaurusRequest {
  String word;

  ThesaurusRequest({
    required this.word,
  });

  Map<String, dynamic> toJson() => {
      'word': word,
    };
}
