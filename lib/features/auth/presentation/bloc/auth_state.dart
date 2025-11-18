import 'package:equatable/equatable.dart';
import 'package:flow/features/auth/domain/entities/user_entity.dart'
    show UserEntity;

abstract class AuthState extends Equatable {
  @override
  List<Object?> get props => [];
}

class AuthInitial extends AuthState {}

class AuthLoading extends AuthState {}

class AuthSuccess extends AuthState {
  final UserEntity user;

  AuthSuccess({required this.user});

  @override
  List<Object?> get props => [user];
}

class SignOutSuccess extends AuthState {}

class AuthFailure extends AuthState {
  final String message;

  AuthFailure({required this.message});

  @override
  List<Object?> get props => [message];
}

class PasswordResetSent extends AuthState {}
