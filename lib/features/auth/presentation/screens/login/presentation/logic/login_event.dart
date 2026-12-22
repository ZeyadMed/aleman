import 'package:equatable/equatable.dart';

class LoginEvent extends Equatable {
  final String phoneNumber;
 

  const LoginEvent({
    required this.phoneNumber,
   
  });

  @override
  List<Object?> get props => [
        phoneNumber,
        
      ];
}