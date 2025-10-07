part of 'auth_bloc.dart';

abstract class AuthEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoginEvent extends AuthEvent {
  final String email;
  final String password;

  LoginEvent({required this.email, required this.password});
}

class RegisterEvent extends AuthEvent {
  final String name;
  final String email;
  final String password;
  final String passwordConfirmation;

  RegisterEvent({
    required this.name,
    required this.email,
    required this.password,
    required this.passwordConfirmation,
  });
}

class LogoutEvent extends AuthEvent {}
