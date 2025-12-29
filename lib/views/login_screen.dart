import 'package:flutter/material.dart';
import 'package:vhuportal_flutter/core/app_colors.dart';
import 'package:vhuportal_flutter/core/app_fonts.dart';
import 'package:vhuportal_flutter/core/app_images.dart';
import 'package:vhuportal_flutter/core/app_spaces.dart';
import 'package:vhuportal_flutter/views/bottom_nav.dart';
import 'package:vhuportal_flutter/views/tongQuan_screen.dart';
import 'package:vhuportal_flutter/widgets/app_button.dart';
import 'package:vhuportal_flutter/widgets/app_textfield.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final TextEditingController txtMSSV = TextEditingController();
    final TextEditingController txtMatKhau = TextEditingController();

    return Scaffold(
      body: SingleChildScrollView(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Image.asset(
                    AppImages.logo,
                    height: 160,
                    width: 160,
                  ),
                ),

                AppSpaces.khoangcachcot,

                Center(
                  child: Text(
                    "Đại học Văn Hiến",
                    style: AppFonts.display_36_bold.copyWith(
                      color: AppColors.color_1,
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                // MSSV
                Text(
                  'Mã sinh viên',
                  style: AppFonts.fontbnt.copyWith(color: Colors.black),
                ),
                const SizedBox(height: 6),
                AppTextfield(
                  controller: txtMSSV,
                  label: 'Nhập MSSV',
                ),

                const SizedBox(height: 16),

                // Password
                Text(
                  'Mật khẩu',
                  style: AppFonts.fontbnt.copyWith(color: Colors.black),
                ),
                const SizedBox(height: 6),
                AppTextfield(
                  controller: txtMatKhau,
                  label: 'Nhập mật khẩu',
                  obscureText: true,
                ),

                const SizedBox(height: 12),

                // Forgot password
                Align(
                  alignment: Alignment.centerRight,
                  child: Text(
                    'Quên mật khẩu?',
                    style: AppFonts.fontbnt.copyWith(
                      color: Colors.blue,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                // Login button
                Center(
                  child: AppButton(
                    text: "Đăng nhập",
                    onPressed: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => BottomNav(),));
                    },
                    width: double.infinity,
                    height: 50,
                    padding: EdgeInsets.zero,
                    textStyle: AppFonts.fontbnt.copyWith(
                      color: AppColors.white,
                    ),
                    backgroundColor: AppColors.color_1,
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
