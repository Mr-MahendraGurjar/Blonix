import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AuthState {
  final bool isLoading;
  final bool isObscure;

  AuthState({this.isLoading = false, this.isObscure = true});

  AuthState copyWith({bool? isLoading, bool? isObscure}) {
    return AuthState(
      isLoading: isLoading ?? this.isLoading,
      isObscure: isObscure ?? this.isObscure,
    );
  }
}

class AuthNotifier extends Notifier<AuthState> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  AuthState build() {
    ref.onDispose(() {
      emailController.dispose();
      passwordController.dispose();
    });
    return AuthState();
  }

  void togglePasswordVisibility() {
    state = state.copyWith(isObscure: !state.isObscure);
  }

  Future<bool> login() async {
    if (formKey.currentState!.validate()) {
      state = state.copyWith(isLoading: true);

      // Simulate API call
      await Future.delayed(const Duration(seconds: 2));

      state = state.copyWith(isLoading: false);
      return true;
    }
    return false;
  }
}

final authProvider = NotifierProvider<AuthNotifier, AuthState>(
  AuthNotifier.new,
);
