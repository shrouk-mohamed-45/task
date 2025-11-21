part of 'auth_cubit.dart';

abstract class AuthCubitState extends Equatable {
  const AuthCubitState();

  @override
  List<Object> get props => [];
}

class AuthInitial extends AuthCubitState {
  @override
  List<Object> get props => [];
}
class EmailSignInLoading extends AuthCubitState {}
class EmailSignInSuccess extends AuthCubitState {}
class EmailSignInFailure extends AuthCubitState {
  final String error;
  const EmailSignInFailure({required this.error});
}

class GoogleSignInLoading extends AuthCubitState {}
class GoogleSignInSuccess extends AuthCubitState {}
class GoogleSignInFailure extends AuthCubitState {
  final String error;
  const GoogleSignInFailure({required this.error});
}

class FacebookSignInLoading extends AuthCubitState {}
class FacebookSignInSuccess extends AuthCubitState {}
class FacebookSignInFailure extends AuthCubitState {
  final String error;
  const FacebookSignInFailure({required this.error});
}
