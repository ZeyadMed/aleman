import 'package:aleman/core/helpers/helpers.dart';
import 'package:aleman/core/http/either.dart';
import 'package:aleman/core/http/failure.dart';
import 'package:aleman/core/http/http.dart';
import 'package:aleman/features/auth/presentation/screens/login/data/login_model_request.dart';

abstract interface class LoginDataSource {
  Future<Either<Failure, RequestOtpResponse>> login({
    required String phoneNumber,
  });
}

class LoginDataSourceImpl implements LoginDataSource {
  final GenericDataSource genericDataSource;
  LoginDataSourceImpl(this.genericDataSource);

  @override
  Future<Either<Failure, RequestOtpResponse>> login({
    required String phoneNumber,
  }) async {
    final result = await genericDataSource.postData<RequestOtpResponse>(
      endpoint: Endpoints.requestOtp,
      data: {'phoneNumber': phoneNumber},
      fromJson: (json) {
        // The API responds with `{message, expiresAtUtc}` at the top level —
        // GenericDataSource may have already unwrapped `data`, so accept both.
        if (json is Map<String, dynamic>) {
          return RequestOtpResponse.fromJson(json);
        }
        if (json is Map) {
          return RequestOtpResponse.fromJson(Map<String, dynamic>.from(json));
        }
        return const RequestOtpResponse(message: '');
      },
      skipAuthRefresh: true,
    );

    return result.fold((fail) => Left(fail), (response) => Right(response));
  }
}
