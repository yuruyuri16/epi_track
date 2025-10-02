import 'package:app_ui/app_ui.dart';
import 'package:authentication_repository/authentication_repository.dart';
import 'package:epi_track/sign_in/sign_in.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignInPage extends StatelessWidget {
  const SignInPage({super.key});

  factory SignInPage.pageBuilder(_, _) => const SignInPage();

  static const path = '/sign-in';
  static const name = 'sign-in';

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => SignInBloc(
        authenticationRepository: context.read<AuthenticationRepository>(),
      ),
      child: const SignInView(),
    );
  }
}

class SignInView extends StatelessWidget {
  const SignInView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'Epi Track',
            style: Theme.of(context).textTheme.headlineLarge,
          ),
          const SizedBox(height: AppSpacing.xxxl),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: SignInForm(),
          ),
        ],
      ),
    );
  }
}
