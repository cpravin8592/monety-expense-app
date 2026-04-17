import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:hugeicons/styles/stroke_rounded.dart';

import '../../../data/model/user.dart';
import '../../../domain/constants/app_constants.dart';
import '../../../domain/routes/app_routes.dart';
import '../../../domain/utils/app_color.dart';
import '../../../domain/utils/app_font.dart';
import '../bloc/user_bloc.dart';
import '../bloc/user_event.dart';
import '../bloc/user_state.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _tecEmail = TextEditingController(),
      _tecPassword = TextEditingController();
  bool isPwdVisible = false;
  final GlobalKey<FormState> _formKey = GlobalKey();
  bool isProceedToLogin = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.white,
      appBar: AppBar(
        surfaceTintColor: AppColor.white,
        backgroundColor: AppColor.white,
        title: Row(
          mainAxisSize: .min,
          spacing: 8,
          children: [
            Image.asset("assets/images/icon.png", height: 32),
            const Text(
              "Monety",
              style: TextStyle(
                fontFamily: AppFont.fontFamilyRegular,
                fontWeight: .bold,
              ),
            ),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          spacing: 16,
          children: [
            const Text(
              "Login",
              style: TextStyle(
                fontFamily: AppFont.fontFamilyRegular,
                fontWeight: .w700,
                fontSize: 24,
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: .start,
                    children: [
                      Text(
                        "Email",
                        style: TextStyle(
                          fontFamily: AppFont.fontFamilyRegular,
                          fontWeight: .w700,
                          fontSize: 18,
                        ),
                      ),
                      Text(
                        "Enter your email here",
                        style: TextStyle(
                          fontFamily: AppFont.fontFamilyRegular,
                          fontWeight: .w400,
                          fontSize: 12,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.grey.shade100,
                          borderRadius: .circular(16),
                        ),
                        child: Row(
                          children: [
                            Container(
                              height: 64,
                              margin: .zero,
                              padding: .symmetric(vertical: 8, horizontal: 16),
                              decoration: BoxDecoration(
                                color: Colors.grey.shade200,
                                borderRadius: .only(
                                  topLeft: .circular(16),
                                  bottomLeft: .circular(16),
                                ),
                              ),
                              child: HugeIcon(
                                icon: HugeIconsStrokeRounded.mail01,
                                color: AppColor.purple,
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: TextFormField(
                                validator: (value) {
                                  if (value!.isEmpty) {
                                    return "Please enter your email";
                                  } else if (!AppConstants.emailRegex.hasMatch(
                                    value,
                                  )) {
                                    return "Please enter valid email id";
                                  }
                                  return null;
                                },
                                controller: _tecEmail,
                                keyboardType: .emailAddress,
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: .w500,
                                  fontFamily: AppFont.fontFamilyRegular,
                                ),
                                decoration: InputDecoration(
                                  hintText: "e,g. abc@gmail.com",
                                  border: .none,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 24),
                      Text(
                        "Password",
                        style: TextStyle(
                          fontFamily: AppFont.fontFamilyRegular,
                          fontWeight: .w700,
                          fontSize: 18,
                        ),
                      ),
                      Text(
                        "Enter your password here",
                        style: TextStyle(
                          fontFamily: AppFont.fontFamilyRegular,
                          fontWeight: .w400,
                          fontSize: 12,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.grey.shade100,
                          borderRadius: .circular(16),
                        ),
                        child: Row(
                          children: [
                            Container(
                              height: 64,
                              margin: .zero,
                              padding: .symmetric(vertical: 8, horizontal: 16),
                              decoration: BoxDecoration(
                                color: Colors.grey.shade200,
                                borderRadius: .only(
                                  topLeft: .circular(16),
                                  bottomLeft: .circular(16),
                                ),
                              ),
                              child: HugeIcon(
                                icon: HugeIconsStrokeRounded.strokeRoundedLockPassword,
                                color: AppColor.purple,
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: StatefulBuilder(
                                builder: (context, ss) {
                                  return TextFormField(
                                    validator: (value) {
                                      if (value!.isEmpty) {
                                        return "Please enter password";
                                      }
                                      return null;
                                    },
                                    obscureText: !isPwdVisible,
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: .w500,
                                      fontFamily: AppFont.fontFamilyRegular,
                                    ),
                                    controller: _tecPassword,
                                    decoration: InputDecoration(
                                      hintText: "e.g. Abcd@1234",
                                      border: .none,
                                      suffixIconConstraints: BoxConstraints(
                                        maxHeight: 64,
                                        maxWidth: 64,
                                      ),
                                      suffixIcon: Padding(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 16.0,
                                        ),
                                        child: IconButton(
                                          padding: .zero,
                                          iconSize: 48,
                                          onPressed: () {
                                            isPwdVisible = !isPwdVisible;
                                            ss(() {});
                                          },
                                          icon: HugeIcon(
                                            icon: isPwdVisible
                                                ? HugeIcons.strokeRoundedView
                                                : HugeIcons
                                                      .strokeRoundedViewOffSlash,
                                            color: AppColor.purple,
                                          ),
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(
              width: .infinity,
              child: BlocConsumer<UserBloc, UserState>(
                buildWhen: (_, _) => isProceedToLogin,
                listenWhen: (_, _) => isProceedToLogin,
                builder: (context, state) {
                  return ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColor.pink,
                      foregroundColor: AppColor.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: .circular(16),
                      ),
                    ),
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        isProceedToLogin = true;
                        context.read<UserBloc>().add(
                          LoginUserEvent(
                            userEmail: _tecEmail.text,
                            userPassword: _tecPassword.text,
                          ),
                        );
                      }
                    },
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 16.0),
                      child: state is UserLoading
                          ? Center(
                              child: CircularProgressIndicator(
                                color: AppColor.white,
                              ),
                            )
                          : Text(
                              "Login",
                              style: TextStyle(
                                fontSize: 18,
                                fontFamily: AppFont.fontFamilyRegular,
                                letterSpacing: 0.5,
                              ),
                            ),
                    ),
                  );
                },
                listener: (context, state) {
                  if (state is UserError) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          state.errorMessage,
                          style: TextStyle(color: AppColor.white),
                        ),
                        backgroundColor: AppColor.red,
                      ),
                    );
                  } else if (state is UserSuccess) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          "${state.user!.name} logged in successfully!",
                          style: TextStyle(color: AppColor.white),
                        ),
                        backgroundColor: AppColor.green,
                      ),
                    );
                    Navigator.pushReplacementNamed(
                      context,
                      AppRoutes.dashboard,
                    );
                  }
                },
              ),
            ),
            InkWell(
              onTap: () {
                isProceedToLogin = false;
                Navigator.pushNamed(context, AppRoutes.register);
              },
              child: RichText(
                text: TextSpan(
                  text: "Don't have an account?",
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 16,
                    fontFamily: AppFont.fontFamilyRegular,
                    fontWeight: .w500,
                  ),
                  children: [
                    WidgetSpan(child: SizedBox(width: 4)),
                    TextSpan(
                      text: "Register",
                      style: TextStyle(
                        color: AppColor.purple,
                        fontSize: 18,
                        fontWeight: .w800,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    super.dispose();
    _tecPassword.dispose();
    _tecEmail.dispose();
  }
}
