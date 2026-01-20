import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:quiz_app/core/common/snack_bar.dart';
import 'package:quiz_app/core/enums/user_role.dart';
import 'package:quiz_app/core/utils/constants/app_shades.dart';
import 'package:quiz_app/features/admin_dashboard/presentation/view/admin_dashboard.dart';
import 'package:quiz_app/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:quiz_app/features/auth/presentation/bloc/auth_event.dart';
import 'package:quiz_app/features/auth/presentation/bloc/auth_state.dart';
import 'package:quiz_app/features/auth/presentation/view/register_page.dart';

class LoginPage extends StatefulWidget {
  final UserRole userType;
  final IconData icon;

  const LoginPage({super.key, required this.userType, required this.icon});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  bool isLoading = false;

  void _onLoginPressed() {
    if (_formKey.currentState!.validate()) {
      context.read<AuthBloc>().add(
        AuthLoginEvent(
          email: _emailController.text.trim(),
          password: _passwordController.text.trim(),
          role: widget.userType,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Icon(widget.icon, size: 80.w, color: Colors.blue),
                const SizedBox(height: 16),
                Text(
                  "${widget.userType.name[0].toUpperCase()}${widget.userType.name.substring(1)} Login",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 32),

                TextFormField(
                  controller: _emailController,
                  decoration: const InputDecoration(labelText: 'Email'),
                  validator: (value) => value!.isEmpty ? 'Enter email' : null,
                ),
                const SizedBox(height: 16),

                TextFormField(
                  controller: _passwordController,
                  obscureText: true,
                  decoration: const InputDecoration(labelText: 'Password'),
                  validator: (value) =>
                      value!.isEmpty ? 'Enter password' : null,
                ),
                const SizedBox(height: 24),
                BlocConsumer<AuthBloc, AuthState>(
                  listener: (context, state) {
                    if (state is AuthAuthenticatedState) {
                      AppSnackBar.show(context, "Login successful");
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              AdminDashboard(role: widget.userType.name),
                        ),
                        (route) => false,
                      );
                    }

                    if (state is AuthFailedState) {
                      debugPrint(state.message);
                      AppSnackBar.show(context, state.message);
                    }
                  },
                  builder: (context, state) {
                    return SizedBox(
                      height: 48.h,
                      child: ElevatedButton(
                        onPressed: _onLoginPressed,
                        child: isLoading
                            ? CupertinoActivityIndicator(color: AppShades.black)
                            : Text(
                                'LOGIN',
                                style: TextStyle(
                                  color: AppShades.white,
                                  fontSize: 16,
                                ),
                              ),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 10),
                Text(
                  "or",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 18),
                ),
                const SizedBox(height: 10),

                SizedBox(
                  height: 48.h,
                  child: OutlinedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        (MaterialPageRoute(
                          builder: (page) => RegisterPage(
                            userType: widget.userType,
                            icon: widget.icon,
                          ),
                        )),
                      );
                    },
                    child: Text(
                      'Create Account',
                      style: TextStyle(color: AppShades.black, fontSize: 16),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
