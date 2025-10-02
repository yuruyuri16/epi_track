import 'package:app_ui/app_ui.dart';
import 'package:epi_track/sign_in/sign_in.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignInForm extends StatelessWidget {
  const SignInForm({super.key});

  @override
  Widget build(BuildContext context) {
    return const AutofillGroup(
      child: Column(
        children: [
          _EmailField(),
          SizedBox(height: AppSpacing.md),
          _PasswordField(),
          SizedBox(height: AppSpacing.md),
          _SignInButton(),
        ],
      ),
    );
  }
}

class _SignInButton extends StatelessWidget {
  const _SignInButton();

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () => context.read<SignInBloc>().add(
        const SignInEvent.signInWithEmailAndPassword(),
      ),
      child: const Text('Sign in'),
    );
  }
}

class _PasswordField extends StatelessWidget {
  const _PasswordField();

  @override
  Widget build(BuildContext context) {
    final errorText = context.select(
      (SignInBloc bloc) => bloc.state.password.displayError.errorText(context),
    );
    final obscurePassword = context.select(
      (SignInBloc bloc) => bloc.state.obscurePassword,
    );
    return AppTextField(
      initialValue: context.read<SignInBloc>().state.password.value,
      onChanged: (password) =>
          context.read<SignInBloc>().add(SignInEvent.passwordChanged(password)),
      labelText: 'Password',
      errorText: errorText,
      textInputAction: TextInputAction.done,
      autocorrect: false,
      autofillHints: const [
        AutofillHints.password,
      ],
      obscureText: obscurePassword,
      prefixIcon: const Icon(Icons.lock_outlined),
      suffixIcon: IconButton(
        onPressed: () => context.read<SignInBloc>().add(
          const SignInEvent.toggleObscurePassword(),
        ),
        icon: obscurePassword
            ? const Icon(Icons.visibility_off)
            : const Icon(Icons.visibility),
      ),
    );
  }
}

class _EmailField extends StatelessWidget {
  const _EmailField();

  @override
  Widget build(BuildContext context) {
    final errorText = context.select(
      (SignInBloc bloc) => bloc.state.email.displayError.errorText(context),
    );
    return AppEmailTextField(
      initialValue: context.read<SignInBloc>().state.email.value,
      onChanged: (email) =>
          context.read<SignInBloc>().add(SignInEvent.emailChanged(email)),
      labelText: 'Email',
      errorText: errorText,
      textInputAction: TextInputAction.next,
      inputFormatters: const [],
    );
  }
}
