import 'package:equatable/equatable.dart';


class RequestOtpResponse extends Equatable {
  final int? statusCode;
  final String message;
  final DateTime? expiresAtUtc;

  const RequestOtpResponse({
    required this.message,
    this.statusCode,
    this.expiresAtUtc,
  });

  factory RequestOtpResponse.fromJson(Map<String, dynamic> json) {
    final inner = json['data'];
    final dataMap = inner is Map ? Map<String, dynamic>.from(inner) : json;

    return RequestOtpResponse(
      statusCode: _toInt(json['statusCode']),
      message: json['message']?.toString() ??
          dataMap['message']?.toString() ??
          '',
      expiresAtUtc: DateTime.tryParse(
        dataMap['expiresAtUtc']?.toString() ?? '',
      ),
    );
  }

  bool get isSuccess => statusCode == null || statusCode == 200;

  static int? _toInt(dynamic v) {
    if (v == null) return null;
    if (v is int) return v;
    return int.tryParse(v.toString());
  }

  @override
  List<Object?> get props => [statusCode, message, expiresAtUtc];
}
