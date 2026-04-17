import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hugeicons/hugeicons.dart';
import 'package:hugeicons/styles/stroke_rounded.dart';

import '../../../data/model/user.dart';
import '../../../domain/constants/app_constants.dart';
import '../../../domain/utils/app_color.dart';
import '../../../domain/utils/app_font.dart';
import '../../on_boarding/bloc/user_bloc.dart';
import '../../on_boarding/bloc/user_event.dart';
import '../../on_boarding/bloc/user_state.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final TextEditingController _tecName = TextEditingController(),
      _tecMobNo = TextEditingController(),
      _tecEmail = TextEditingController(),
      _tecPassword = TextEditingController(),
      _tecCnfPassword = TextEditingController(),
      _tecLimit = TextEditingController();
  bool isPwdVisible = false, isCnfPwdVisible = false;
  final GlobalKey<FormState> _formKey = GlobalKey();
  late User? user;

  bool isButtonClicked = false;

  @override
  void initState() {
    super.initState();
    context.read<UserBloc>().add(GetUserDetailsEvent());
  }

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
          crossAxisAlignment: .start,
          children: [
            const Text(
              "My Profile",
              style: TextStyle(
                fontFamily: AppFont.fontFamilyRegular,
                fontWeight: .w700,
                fontSize: 24,
              ),
            ),
            Expanded(
              child: BlocBuilder<UserBloc, UserState>(
                builder: (context, state) {
                  if (state is UserLoading) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: .center,
                        children: [
                          CircularProgressIndicator(),
                          Text(state.message),
                        ],
                      ),
                    );
                  } else if (state is UserError) {
                    return Center(child: Text(state.errorMessage));
                  } else if (state is UserDetailsSuccess &&
                      state.user != null) {
                    user = state.user;
                    _tecName.text = user!.name;
                    _tecEmail.text = user!.email;
                    _tecMobNo.text = user!.mobNo;
                    _tecPassword.text = user!.password;
                    _tecCnfPassword.text = user!.password;
                    _tecLimit.text = user!.budget.toStringAsFixed(2);
                    return SingleChildScrollView(
                      child: Form(
                        key: _formKey,
                        child: Column(
                          crossAxisAlignment: .start,
                          children: [
                            Text(
                              "User name",
                              style: TextStyle(
                                fontFamily: AppFont.fontFamilyRegular,
                                fontWeight: .w700,
                                fontSize: 18,
                              ),
                            ),
                            Text(
                              "Enter your name here",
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
                                    padding: .symmetric(
                                      vertical: 8,
                                      horizontal: 16,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Colors.grey.shade200,
                                      borderRadius: .only(
                                        topLeft: .circular(16),
                                        bottomLeft: .circular(16),
                                      ),
                                    ),
                                    child: HugeIcon(
                                      icon: HugeIconsStrokeRounded
                                          .strokeRoundedUser,
                                      color: AppColor.purple,
                                    ),
                                  ),
                                  const SizedBox(width: 16),
                                  Expanded(
                                    child: TextFormField(
                                      validator: (value) {
                                        if (value!.isEmpty) {
                                          return "Please enter your name";
                                        }
                                        return null;
                                      },
                                      controller: _tecName,
                                      keyboardType: .text,
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontFamily: AppFont.fontFamilyRegular,
                                        fontWeight: .w500,
                                      ),
                                      decoration: InputDecoration(
                                        hintText: "e.g. John Doe",
                                        border: .none,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 24),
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
                                    padding: .symmetric(
                                      vertical: 8,
                                      horizontal: 16,
                                    ),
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
                                      enabled: false,
                                      validator: (value) {
                                        if (value!.isEmpty) {
                                          return "Please enter your email";
                                        } else if (!AppConstants.emailRegex
                                            .hasMatch(value)) {
                                          return "Please enter valid email id";
                                        }
                                        return null;
                                      },
                                      controller: _tecEmail,
                                      keyboardType: .emailAddress,
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontFamily: AppFont.fontFamilyRegular,
                                        fontWeight: .w500,
                                      ),
                                      decoration: InputDecoration(
                                        hintText: "e.g. abc@gmail.com",
                                        border: .none,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 24),
                            Text(
                              "Mobile Number",
                              style: TextStyle(
                                fontFamily: AppFont.fontFamilyRegular,
                                fontWeight: .w700,
                                fontSize: 18,
                              ),
                            ),
                            Text(
                              "Enter your mobile number here",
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
                                    padding: .symmetric(
                                      vertical: 8,
                                      horizontal: 16,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Colors.grey.shade200,
                                      borderRadius: .only(
                                        topLeft: .circular(16),
                                        bottomLeft: .circular(16),
                                      ),
                                    ),
                                    child: HugeIcon(
                                      icon: HugeIconsStrokeRounded.call,
                                      color: AppColor.purple,
                                    ),
                                  ),
                                  const SizedBox(width: 16),
                                  Expanded(
                                    child: TextFormField(
                                      validator: (value) {
                                        if (value!.isEmpty) {
                                          return "Please enter your mobile number";
                                        } else if (!AppConstants.mobileRegex
                                            .hasMatch(value)) {
                                          return "Please enter valid mobile number";
                                        }
                                        return null;
                                      },
                                      controller: _tecMobNo,
                                      keyboardType: .number,
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: .w500,
                                        fontFamily: AppFont.fontFamilyRegular,
                                      ),
                                      inputFormatters: [
                                        LengthLimitingTextInputFormatter(10),
                                      ],
                                      decoration: InputDecoration(
                                        hintText: "e.g. 9876543210",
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
                                    padding: .symmetric(
                                      vertical: 8,
                                      horizontal: 16,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Colors.grey.shade200,
                                      borderRadius: .only(
                                        topLeft: .circular(16),
                                        bottomLeft: .circular(16),
                                      ),
                                    ),
                                    child: HugeIcon(
                                      icon: HugeIconsStrokeRounded
                                          .strokeRoundedLockPassword,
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
                                            fontFamily:
                                                AppFont.fontFamilyRegular,
                                          ),
                                          controller: _tecPassword,
                                          decoration: InputDecoration(
                                            hintText: "e.g. Abcd@1234",
                                            border: .none,
                                            suffixIconConstraints:
                                                BoxConstraints(
                                                  maxHeight: 64,
                                                  maxWidth: 64,
                                                ),
                                            suffixIcon: Padding(
                                              padding:
                                                  const EdgeInsets.symmetric(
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
                                                      ? HugeIcons
                                                            .strokeRoundedView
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
                            const SizedBox(height: 24),
                            Text(
                              "Confirm Password",
                              style: TextStyle(
                                fontFamily: AppFont.fontFamilyRegular,
                                fontWeight: .w700,
                                fontSize: 18,
                              ),
                            ),
                            Text(
                              "Confirm your password here",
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
                                    padding: .symmetric(
                                      vertical: 8,
                                      horizontal: 16,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Colors.grey.shade200,
                                      borderRadius: .only(
                                        topLeft: .circular(16),
                                        bottomLeft: .circular(16),
                                      ),
                                    ),
                                    child: HugeIcon(
                                      icon: HugeIconsStrokeRounded
                                          .strokeRoundedLockPassword,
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
                                              return "Please confirm password.";
                                            } else if (value !=
                                                _tecPassword.text) {
                                              return "Password and Confirm Password should be same.";
                                            }
                                            return null;
                                          },
                                          obscureText: !isCnfPwdVisible,
                                          style: TextStyle(
                                            fontSize: 16,
                                            fontFamily:
                                                AppFont.fontFamilyRegular,
                                            fontWeight: .w500,
                                          ),
                                          controller: _tecCnfPassword,
                                          decoration: InputDecoration(
                                            hintText: "e.g. Abcd@1234",
                                            border: .none,
                                            suffixIconConstraints:
                                                BoxConstraints(
                                                  maxHeight: 64,
                                                  maxWidth: 64,
                                                ),
                                            suffixIcon: Padding(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                    horizontal: 16.0,
                                                  ),
                                              child: IconButton(
                                                padding: .zero,
                                                iconSize: 48,
                                                onPressed: () {
                                                  isCnfPwdVisible =
                                                      !isCnfPwdVisible;
                                                  ss(() {});
                                                },
                                                icon: HugeIcon(
                                                  icon: isCnfPwdVisible
                                                      ? HugeIcons
                                                            .strokeRoundedView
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
                            const SizedBox(height: 24),
                            Text(
                              "Set Limit",
                              style: TextStyle(
                                fontFamily: AppFont.fontFamilyRegular,
                                fontWeight: .w700,
                                fontSize: 18,
                              ),
                            ),
                            Text(
                              "Enter monthly limit to spend here",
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
                                    padding: .symmetric(
                                      vertical: 8,
                                      horizontal: 16,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Colors.grey.shade200,
                                      borderRadius: .only(
                                        topLeft: .circular(16),
                                        bottomLeft: .circular(16),
                                      ),
                                    ),
                                    child: HugeIcon(
                                      icon: HugeIconsStrokeRounded
                                          .strokeRoundedRupee,
                                      color: AppColor.purple,
                                    ),
                                  ),
                                  const SizedBox(width: 16),
                                  Expanded(
                                    child: TextFormField(
                                      controller: _tecLimit,
                                      keyboardType: .numberWithOptions(
                                        decimal: true,
                                      ),
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: .w500,
                                        fontFamily: AppFont.fontFamilyRegular,
                                      ),
                                      decoration: InputDecoration(
                                        hintText: "e.g. 4000.00",
                                        border: .none,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  } else {
                    return SizedBox.shrink();
                  }
                },
              ),
            ),
            SizedBox(
              width: .infinity,
              child: BlocConsumer<UserBloc, UserState>(
                buildWhen: (_, _) => isButtonClicked,
                listenWhen: (_, _) => isButtonClicked,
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
                        isButtonClicked = true;
                        context.read<UserBloc>().add(
                          UpdateUserEvent(
                            User(
                              id: user!.id,
                              name: _tecName.text,
                              email: _tecEmail.text,
                              mobNo: _tecMobNo.text,
                              password: _tecPassword.text,
                              balance: 0,
                              budget: _tecLimit.text.isNotEmpty
                                  ? double.parse(_tecLimit.text)
                                  : 0,
                              createdAt: DateTime.now().millisecondsSinceEpoch,
                            ),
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
                              "Update Profile",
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
                  } else if (state is UserDetailsSuccess) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          "Profile updated successfully!",
                          style: TextStyle(color: AppColor.white),
                        ),
                        backgroundColor: AppColor.green,
                      ),
                    );
                  }
                  isButtonClicked = false;
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    super.dispose();
    _tecName.dispose();
    _tecPassword.dispose();
    _tecCnfPassword.dispose();
    _tecEmail.dispose();
    _tecMobNo.dispose();
  }
}
