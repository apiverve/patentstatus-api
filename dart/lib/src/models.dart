/// Response models for the Patent Status API.

/// API Response wrapper.
class PatentstatusResponse {
  final String status;
  final dynamic error;
  final PatentstatusData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  PatentstatusResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory PatentstatusResponse.fromJson(Map<String, dynamic> json) => PatentstatusResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? PatentstatusData.fromJson(json['data']) : null,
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

/// Response data for the Patent Status API.

class PatentstatusData {
  String? patentNumber;
  String? type;
  String? title;
  String? grantDate;
  String? filingDate;
  dynamic priorityDate;
  String? status;
  bool? inForce;
  String? expirationDate;
  String? expirationBasis;
  num? termAdjustmentDays;
  bool? terminalDisclaimer;
  bool? maintenanceFeesRequired;
  List<PatentstatusDataFeespaidItem>? feesPaid;
  dynamic nextFeeDue;
  dynamic lapsedOn;
  List<PatentstatusDataEventsItem>? events;
  PatentstatusDataDataasof? dataAsOf;

  PatentstatusData({
    this.patentNumber,
    this.type,
    this.title,
    this.grantDate,
    this.filingDate,
    this.priorityDate,
    this.status,
    this.inForce,
    this.expirationDate,
    this.expirationBasis,
    this.termAdjustmentDays,
    this.terminalDisclaimer,
    this.maintenanceFeesRequired,
    this.feesPaid,
    this.nextFeeDue,
    this.lapsedOn,
    this.events,
    this.dataAsOf,
  });

  factory PatentstatusData.fromJson(Map<String, dynamic> json) => PatentstatusData(
      patentNumber: json['patentNumber'],
      type: json['type'],
      title: json['title'],
      grantDate: json['grantDate'],
      filingDate: json['filingDate'],
      priorityDate: json['priorityDate'],
      status: json['status'],
      inForce: json['inForce'],
      expirationDate: json['expirationDate'],
      expirationBasis: json['expirationBasis'],
      termAdjustmentDays: json['termAdjustmentDays'],
      terminalDisclaimer: json['terminalDisclaimer'],
      maintenanceFeesRequired: json['maintenanceFeesRequired'],
      feesPaid: (json['feesPaid'] as List?)?.map((e) => PatentstatusDataFeespaidItem.fromJson(e)).toList(),
      nextFeeDue: json['nextFeeDue'],
      lapsedOn: json['lapsedOn'],
      events: (json['events'] as List?)?.map((e) => PatentstatusDataEventsItem.fromJson(e)).toList(),
      dataAsOf: json['dataAsOf'] != null ? PatentstatusDataDataasof.fromJson(json['dataAsOf']) : null,
    );
}

class PatentstatusDataFeespaidItem {
  num? feeYear;
  String? paidOn;

  PatentstatusDataFeespaidItem({
    this.feeYear,
    this.paidOn,
  });

  factory PatentstatusDataFeespaidItem.fromJson(Map<String, dynamic> json) => PatentstatusDataFeespaidItem(
      feeYear: json['feeYear'],
      paidOn: json['paidOn'],
    );
}

class PatentstatusDataEventsItem {
  String? code;
  String? date;
  String? description;

  PatentstatusDataEventsItem({
    this.code,
    this.date,
    this.description,
  });

  factory PatentstatusDataEventsItem.fromJson(Map<String, dynamic> json) => PatentstatusDataEventsItem(
      code: json['code'],
      date: json['date'],
      description: json['description'],
    );
}

class PatentstatusDataDataasof {
  String? patents;
  String? maintenanceFees;

  PatentstatusDataDataasof({
    this.patents,
    this.maintenanceFees,
  });

  factory PatentstatusDataDataasof.fromJson(Map<String, dynamic> json) => PatentstatusDataDataasof(
      patents: json['patents'],
      maintenanceFees: json['maintenanceFees'],
    );
}

class PatentstatusRequest {
  String patent;

  PatentstatusRequest({
    required this.patent,
  });

  Map<String, dynamic> toJson() => {
      'patent': patent,
    };
}
